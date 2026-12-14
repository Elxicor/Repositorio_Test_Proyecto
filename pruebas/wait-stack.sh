#!/usr/bin/env bash
set -euo pipefail

# users-seed es un trabajo de una sola ejecución y termina con estado 0.
# `docker compose up --wait` lo interpreta como servicio detenido, por lo
# que verificamos explícitamente los servicios permanentes y la semilla.
services=(users-db product-db order-db users products orders gateway)
for attempt in {1..36}; do
  ready=true
  for service in "${services[@]}"; do
    container=$(docker compose ps -q "$service")
    if [[ -z "$container" ]]; then
      ready=false
      break
    fi
    health=$(docker inspect -f '{{.State.Health.Status}}' "$container")
    if [[ "$health" != healthy ]]; then
      ready=false
      break
    fi
  done
  if [[ "$ready" == true ]]; then
    seed=$(docker compose ps -aq users-seed)
    seed_state=$(docker inspect -f '{{.State.Status}}:{{.State.ExitCode}}' "$seed")
    if [[ "$seed_state" == 'exited:0' ]]; then
      echo 'Microservicios saludables y semilla completada.'
      exit 0
    fi
  fi
  sleep 5
done
docker compose ps
docker compose logs --tail 40
echo 'El stack no alcanzó un estado saludable.' >&2
exit 1
