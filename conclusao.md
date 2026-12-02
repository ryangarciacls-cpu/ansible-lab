## Reflexão final

Durante o desenvolvimento deste trabalho, o principal foi compreender que as ferramentas de DevOps se complementam.
O Vagrant permite criar ambientes padronizados, o Ansible automatiza a configuração dessas máquinas com a mesma configuração padrão, o Git mantém o controle das alterações, e o SonarQube e o Jenkins auxiliam na análise e na automação da entrega.

Alguns erros demoraram mais para serem resolvidos. O primeiro foi a falha de conexão do WinRM ao tentar mexer na máquina pelo Ansible.
É o mesmo erro que já tinha sido comentado em aula, que dava porque a rede estava como pública, e o Windows bloqueia.
A solução foi liberar a regra no firewall e verificar a configuração do WinRM.

Outro ponto foi o conflito de IP entre as máquinas virtuais do Jenkins e do SonarQube, que estavam configuradas com "192.168.1.6".
Foi necessário testar com endereços diferentes na rede privada.

Após executar `git init`, `git add .` e `git commit`, o histórico passou a ser exibido corretamente, com 27 arquivos versionados.
Os avisos de "LF will be replaced by CRLF" que apareceram foram apenas avisos do Windows sobre quebra de linha, e não erros.

De forma geral, a ferramenta que considerei mais útil foi o Ansible, porque depois dos playbooks, a configuração das máquinas passou a ser repetível e com menos risco de erro manual. Assim não foi preciso criar tudo do início como antes.