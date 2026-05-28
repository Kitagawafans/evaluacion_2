#!/bin/bash
docker stop app-eva2 || true
docker rm app-eva2 || true
docker build -t app-muestra .
# Aquí configuramos el puerto 9999 solicitado
docker run -t -d -p 9999:8080 --name app-eva2 app-muestra
