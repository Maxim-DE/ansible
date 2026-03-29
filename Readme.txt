


Настройку ключа сделал 
доработки 
- VSC  - расширение добавить что бы не было ошибок 
- Собрать докер с ансиблом что бы каждый раз make туда не ставить 
  В принципе можно сделать как.. взять тек ошраз и в него доставить все что надо !! и запушить его в свою репу 
- Добавить все что можно в гит 





Запуск плейбука 

Запуск плейбука 
ansible-playbook playbooks/playbook.yml

ansible-playbook -i inventory/production/hosts playbooks/playbook.yml


Устанока  make 
apk update && apk add make
pip install ansible-lint    -  установить 



Команда на запуск докера с ансибл 

Для cmd 
docker run -it -v %cd%:/workspace -w /workspace ghcr.io/sky22333/ansible-ui /bin/sh

Для терминала VSC 
docker run -it -v ${PWD}:/workspace -w /workspace ghcr.io/sky22333/ansible-ui /bin/sh



Создание ключа 

mkdir -p .ssh
cd .ssh

# Создать ключ (без пароля для автоматизации)
ssh-keygen -t rsa -b 4096 -f id_rsa -N ""

# Скопировать публичный ключ на целевые серверы
ssh-copy-id -i id_rsa.pub user@target-server



# Это делается один раз при настройке окружения
cd /workspace
mkdir -p .ssh
ssh-keygen -t rsa -b 4096 -f .ssh/id_rsa -N ""