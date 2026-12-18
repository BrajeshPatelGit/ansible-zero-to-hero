#!/bin/bash

export ANSIBLE_GATHERING=explicit

ansible all -i inventory -m command -a "uptime"

cat << 'EOF' > playbook.yml
---
- name: Get host details
  hosts: all
  tasks:
    - name: Cat /etc/redhat-release
      command: cat /etc/redhat-release
EOF

ansible-playbook -i inventory playbook.yml -vv
