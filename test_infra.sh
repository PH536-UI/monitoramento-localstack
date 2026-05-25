#!/bin/bash

echo -e "\033[1;34m===============================================\033[0m"
echo -e "\033[1;34m   VALIDANDO INFRAESTRUTURA INTEGRABIZ-VPC     \033[0m"
echo -e "\033[1;34m===============================================\033[0m"

# 1. Teste Frontend -> Backend
echo -n "1. Testando conexao Frontend -> Backend... "
if docker exec ec2-servidor-web wget -qO- http://ec2-servidor-app > /dev/null 2>&1; then
    echo -e "\033[1;32m[ OK ]\033[0m"
else
    echo -e "\033[1;31m[ FALHOU ]\033[0m"
fi

# 2. Teste Backend -> Banco de Dados
echo -n "2. Testando conexao Backend -> Banco (5432)... "
if docker exec ec2-servidor-app nc -zv ec2-banco-dados 5432 > /dev/null 2>&1; then
    echo -e "\033[1;32m[ OK ]\033[0m"
else
    echo -e "\033[1;31m[ FALHOU ]\033[0m"
fi

echo -e "\033[1;34m===============================================\033[0m"
