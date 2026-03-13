Requirements
------------
This role requires Ansible 2.4 or higher and platform requirements are listed
in the metadata file.

Variables in hosts file ./hosts
--------------
[vm29-nginx-proxy]
f29-10.site.com                domains='["*.site.com","*.site.com","*.site.com"]'


Example to use this role.
On default role apply for f29.site.com proxy host in main.yaml
- hosts: vm29-nginx-proxy 	# if necessary, change to

Default location of all certificates at host which described in inventory file
path_to_cert: '/etc/pki/nonproduction/'	# for test goal
path_to_cert: '/etc/pki/' 		# for prod goal
# LETSENCRYPT PRODUCTION URL (ACME DIRECTORY), BE CAREFULL BEFORE UNCOMMITING THIS VAR
le_env: "https://acme-v01.api.letsencrypt.org/directory"		# for test goal
le_env: "https://acme-staging-v02.api.letsencrypt.org/directory"	# for prod goal

Copy of certificates is on the second proxy server f40.domain.local

ansible-playbook main.yaml --ask-vault-pass

The next command will generate a productions ssl certificate:

    ansible-playbook main.yaml --ask-vault-pass --extra-vars "le_env=https://acme-v01.api.letsencrypt.org/directory path_to_cert=/etc/pki"

The next command will generate a fake ssl certificate, used only for testing:
    ansible-playbook /etc/ansible/playbooks/UpdateSSLKey.yml -i /etc/ansible/inventories/hosts --ask-vault-pass

To limit execution for specific a specific host's group or to a specifica host use directive --limit:

    ansible-playbook main.yaml --ask-vault-pass --limit linux-http-apache

