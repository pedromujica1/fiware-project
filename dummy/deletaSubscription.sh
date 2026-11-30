for id in $(curl -s http://localhost:1026/v2/subscriptions \
  -H 'fiware-service: openiot' \
  -H 'fiware-servicepath: /airQuality' | jq -r '.[].id'); do
  echo "Deletando subscription: $id"
  curl -s -X DELETE "http://localhost:1026/v2/subscriptions/$id" \
    -H 'fiware-service: openiot' \
    -H 'fiware-servicepath: /airQuality'
done

curl -s http://localhost:1026/v2/subscriptions \
  -H 'fiware-service: openiot' \
  -H 'fiware-servicepath: /airQuality' | jq
