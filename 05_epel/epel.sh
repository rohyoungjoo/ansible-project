#!/bin/bash


BASEDIR=/home/ansible/ansible/05_epel
cd $BASEDIR


#1) ansible.cfg 파일 설정
cat << EOF > ansible.cfg
[defaults]
inventory = ./inventory
[privilege_escalation]
become = true
EOF

# 2) inventory 파일 생성
cat << EOF > inventory
ansible1
ansible2
ansible3
ansible4
EOF

# 3) epel.yml 실행
ansible-playbook epel.yml