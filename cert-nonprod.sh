#!/bin/bash
#if [ -z "$1" ]; then
#    echo "Генерация сертификата введите имя папки /etc/pki/..."
#    cat ./hosts_ssh
#  exit 0
#fi

#if [ -z "$1" ]; then
#    echo "Генерация сертификата введите имя домена/сайта"
#    cat ./hosts_ssh
#  exit 0
#fi

#stage

ansible-playbook main.yaml -i ./hosts --ask-vault-pass --extra-vars "le_env=https://acme-staging-v02.api.letsencrypt.org/directory path_to_cert=/etc/pki/nonproduction/ NeedVpn=false"
