#/usr/bin/sh

log=/home/admin/na_oracle_clone_anf/logs/ora_clone_`date +"%Y-%m%d-%H%M%S"`.log

echo "Begin Oracle standby DB clone or refresh at `date +"%Y-%m%d-%H%M%S"`" >> $log

cd /home/admin/na_oracle_clone_anf
/home/admin/.local/bin/ansible-playbook -i hosts oracle_clone_asm_anf.yml -u azureuser -e @vars/vars.yml >> $log 2>&1

echo "End Oracle standby DB clone or refresh at `date +"%Y-%m%d-%H%M%S"`" >> $log
