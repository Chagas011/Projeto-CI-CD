#!/bin/bash
echo "🚀 Criando as imagens...."

docker build -t usuarioDockerHub/projeto-backend:1.0 backend/.
docker build -t usuarioDockerHub/projeto-database:1.0 database/.

echo "📦 Realizando push das imagens..."
docker push usuarioDockerHub/projeto-backend:1.0
docker push usuarioDockerHub/projeto-database:1.0

echo "🔑 Criando as secrets...."
kubectl apply -f ./secrets.yml

echo "⚙️ Criando configMaps...."
kubectl apply -f ./configMap.yml   # só se existir esse arquivo

echo "📡 Criando serviços no cluster Kubernetes..."
kubectl apply -f ./services.yml 

echo "🛠️ Criando os deployments..."