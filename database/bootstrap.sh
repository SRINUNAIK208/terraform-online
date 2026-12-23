#!/bin/bash

sudo dnf install ansible -y 
ansible-pull -U https://github.com/SRINUNAIK208/Ansible-online-roles.git -e component=$1 main.yaml