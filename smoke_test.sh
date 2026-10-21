#!/bin/bash
IMAGE="ceamsa/grafana:1.0.0"
CONTAINER="ceamsa-grafana-smoke"

docker run -d --name $CONTAINER \
  -e GF_SECURITY_ADMIN_PASSWORD=admin \
  -e DB_PASSWORD=test \
  -p 3001:3000 $IMAGE

sleep 10

RESPONSE=$(curl -s http://localhost:3001/api/health)
echo "Respuesta: $RESPONSE"

docker stop $CONTAINER && docker rm $CONTAINER

echo "$RESPONSE" | grep -q "ok" && echo "SMOKE TEST: OK" && exit 0
echo "SMOKE TEST: FALLIDO" && exit 1
