#!/bin/bash

# Nome do container
CONTAINER_NAME="localstack"

echo "--- Iniciando Automação de Edição/Deploy ---"

# 1. Verifica/Inicia o LocalStack
if [ ! "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
    echo "Subindo o LocalStack..."
    docker rm -f $CONTAINER_NAME 2>/dev/null
    docker run -d --name $CONTAINER_NAME -p 4566:4566 -p 4510-4559:4510-4559 localstack/localstack:3.7.2
    
    echo "Aguardando LocalStack ficar pronto..."
    until $(curl -s http://localhost:4566/_localstack/health | grep -q "Ready"); do
        sleep 2
    done
fi

# 2. Executa o Terraform
echo "Aplicando alterações com Terraform..."
terraform init
terraform apply -auto-approve

echo "--- Processo Finalizado com Sucesso ---"
