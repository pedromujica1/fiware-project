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

#deleta e ve statiscs do orion
 curl -s -X DELETE localhost:1026/statistics | jq
 curl -s -X GET localhost:1026/statistics | jq

#ve estataticas do cygnus
 curl -s http://localhost:5080/v1/stats | jq

# notificacao do cygnus
fiware-user@fiware-user-B450M-DS3H-V2:~/Desktop/fiware/pedro/fiware-project/dummy$ curl -s http://localhost:1026/v2/subscriptions \
  -H 'fiware-service: openiot' \
  -H 'fiware-servicepath: /airQuality' | jq
[
  {
    "id": "6b23216f428ce0e914064bf4",
    "description": "Notify Cygnus only sensor attrs",
    "status": "active",
    "subject": {
      "entities": [
        {
          "idPattern": ".*",
          "type": "WeatherObserved"
        }
      ],
      "condition": {
        "attrs": [
          "temperature",
          "pressure",
          "relative_humidity",
          "TimeInstant"
        ],
        "notifyOnMetadataChange": true
      }
    },
    "notification": {
      "timesSent": 59332,
      "lastNotification": "2026-12-17T14:23:50.000Z",
      "attrs": [
        "temperature",
        "pressure",
        "relative_humidity",
        "TimeInstant"
      ],
      "onlyChangedAttrs": true,
      "attrsFormat": "normalized",
      "http": {
        "url": "http://cygnus:5055/notify"
      },
      "lastSuccess": "2026-12-17T14:23:50.000Z",
      "lastSuccessCode": 200,
      "covered": false
    }
  }
]
