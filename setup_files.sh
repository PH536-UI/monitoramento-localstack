#!/bin/bash
echo "Corrigindo arquivos..."
cat <<EOF > modules/lb/variables.tf
variable "vpc_id" {}
variable "public_subnet_ids" {}
EOF
echo "Pronto!"
