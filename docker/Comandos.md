## Versão Estável

```bash
docker compose -f compose-padrao.yml up

```

```bash
docker compose -f compose-padrao.yml logs -f

```

```bash
docker compose -f compose-padrao.yml down


```

```bash
docker compose -f compose-padrao.yml ps
```



## Versão para testes de escalabilidade

```bash
docker compose up
```

# Verifica arquivo de configuraçao do cygnus
```bash
docker exec -it fiware-cygnus cat /opt/apache-flume/conf/agent.conf
```

# Verifica config do PostgreSQL
```bash
pedro@ccsc-lscdesktop6:~/projects/fiware-project/docker$ docker exec -it db-postgres psql -U postgres -c "SHOW config_file;"
           config_file           
---------------------------------
 /etc/postgresql/postgresql.conf
(1 row)

pedro@ccsc-lscdesktop6:~/projects/fiware-project/docker$ docker exec -it db-postgres psql -U postgres -c "
SELECT name, setting, unit, source 
FROM pg_settings 
WHERE name IN (
  'max_connections',
  'shared_buffers',
  'wal_buffers',
  'checkpoint_completion_target',
  'max_wal_size',
  'min_wal_size',
  'synchronous_commit',
  'effective_io_concurrency',
  'random_page_cost',
  'max_worker_processes',
  'max_parallel_workers',
  'max_parallel_workers_per_gather',
  'max_parallel_maintenance_workers'
);"
```

```bash
curl -s 'http://localhost:1026/v2/subscriptions'   -H 'fiware-service: openiot'   -H 'fiware-servicepath: /#' | jq
```

```bash
docker exec -it $(docker ps -qf "name=iotagent-lora") grep -n "logLevel" /opt/iotagent-lora/docker/config-docker.js
```


Grafana dashboard 14282
