# Funções auxiliares. Use dentro de ~/projects/fiware-project/docker (source testes/helpers.sh)

CONTAINERS="docker-orion-1 docker-iotagent-lora-1 docker-mongodb-1 fiware-cygnus db-postgres mosquitto"

cpu_stat() {   # throttling de CPU por container (cgroup v2)
  for c in $CONTAINERS; do
    id=$(docker inspect -f '{{.Id}}' $c)
    echo "$c $(grep -E 'nr_periods|nr_throttled|throttled_usec' /sys/fs/cgroup/system.slice/docker-$id.scope/cpu.stat | tr '\n' ' ')"
  done
}

TABELAS="openiot.airquality_weatherobserved_mydevice_weatherobserved" 

rows() {
  local total=0 n t
  for t in $TABELAS; do 
    n=$(docker exec db-postgres psql -U postgres -d postgres -tAc "SELECT count(*) FROM $t" 2>/dev/null || echo 0)
    total=$((total + ${n:-0}))
  done
  echo "$total"
}

limpa() {      # TRUNCATE nas tabelas do Cygnus: rode ANTES de `antes`, para a rodada começar com a tabela vazia
  for t in $TABELAS; do
    docker exec db-postgres psql -U postgres -d postgres -c "TRUNCATE $t" || echo "(tabela $t ainda não existe)"
  done
}


antes() {      # uso: antes <tag> [arquivo.env]   (sem o 2º argumento = rodada SEM limites, compose original)
  mkdir -p resultados
  if [ -n "$2" ]; then cp "$2" "resultados/$1.env"; else echo "(sem .env: rodada sem limites)"; fi
  cpu_stat > "resultados/$1.antes"
  rows > "resultados/$1.rows_antes"
  echo "snapshot ANTES ok: $1"
}

monitora() {   # uso: monitora <tag>   (Ctrl+C assim que o teste terminar)
  echo "monitorando $1 (Ctrl+C ao fim do teste)..."
  while true; do
    docker stats --no-stream --format '{{.Name}},{{.CPUPerc}},{{.MemUsage}}' | sed "s/^/$(date +%T),/"
    sleep 5
  done > "resultados/$1.stats.csv"
}

checagens() {  # OOM, reinícios, erros do Cygnus e fila do Orion
  docker inspect $(docker compose ps -aq) --format '{{.Name}} OOM={{.State.OOMKilled}} restarts={{.RestartCount}} exit={{.State.ExitCode}}'
  echo "--- Cygnus (canal/exception) ---"
  docker logs --since 10m fiware-cygnus 2>&1 | grep -iE "channel|exception" | tail -20
  echo "--- Orion /statistics ---"
  curl -s localhost:1026/statistics | python3 -m json.tool | head -60
}

depois() {     # uso: depois <tag>
  echo "aguardando flush do Cygnus (batch_timeout = 30 s)..."
  sleep 40
  cpu_stat > "resultados/$1.depois"
  rows > "resultados/$1.rows_depois"
  echo "snapshot DEPOIS ok: $1"
  checagens
}