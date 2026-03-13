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

ansible-playbook main.yaml -i ./hosts --ask-vault-pass --extra-vars '{"domains":["site.com","*.site.com"]}' 
