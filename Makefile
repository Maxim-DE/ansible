.PHONY: help playbook deploy check

# Переменные
INVENTORY = inventory/production/hosts
PLAYBOOK = playbooks/ssh-setup.yml --ask-become-pass
PLAYBOOK-KEY = playbooks/ssh-setup.yml

help:
	@echo "Доступные команды:"
	@echo "  make playbook   - Запустить основной плейбук"
	@echo "  make check      - Запустить в режиме проверки (dry-run)"
	@echo "  make deploy     - Запустить с подробным выводом"
	@echo "  make ping       - Проверить подключение к серверам"
	@echo "  make shell      - Запустить интерактивную сессию"

playbook-key:
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK-KEY)

playbook:
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK)

check:
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK) --check

deploy:
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK) -v

ping:
	ansible -i $(INVENTORY) all -m ping

shell:
	ansible -i $(INVENTORY) all -m shell -a "/bin/bash"