#!/bin/bash

# Criar arquivos na raiz
touch main.tf
touch variables.tf

# Criar estrutura de módulos
mkdir -p modules/instances
touch modules/instances/instances.tf
touch modules/instances/outputs.tf
touch modules/instances/variables.tf

mkdir -p modules/storage
touch modules/storage/storage.tf
touch modules/storage/outputs.tf
touch modules/storage/variables.tf


mkdir -p modules/network
touch modules/network/network.tf
touch modules/network/outputs.tf
touch modules/network/variables.tf


mkdir -p modules/firewall
touch modules/firewall/firewall.tf
touch modules/firewall/outputs.tf
touch modules/firewall/variables.tf


terraform import instances.tf-instance-1 <ID>
terraform import instances.tf-instance-2 <ID>
