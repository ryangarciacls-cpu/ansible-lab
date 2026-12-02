# Lab DevOps - Ansible + Vagrant + Easy Notes

**Aluno:** Ryan Garcia
**Disciplina:** Fundamentos de DevOps

Projeto de laboratório com automação de infraestrutura utilizando Vagrant para subir as máquinas virtuais e Ansible para configurar o ambiente e subir a aplicação Easy Notes (Java + MariaDB).

## Estrutura do projeto

- `control-node/` - Máquina de controle do Ansible, com os playbooks e roles
- `app01/` - Máquina da aplicação
- `db01/` - Máquina do banco de dados
- `control-node/ansible/playbooks/app.yml` - Playbook da aplicação
- `control-node/ansible/playbooks/db.yaml` - Playbook do banco de dados
- `control-node/ansible/roles/` - Roles de configuração do SO e do MariaDB

## Como executar

```bash
vagrant up
vagrant ssh control-node
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/db.yaml
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/app.yml