INVENTORY := inventories/demo/hosts.yml

render:
	ansible-playbook -i $(INVENTORY) playbooks/render_candidate.yml

drift:
	ansible-playbook -i $(INVENTORY) playbooks/drift_report.yml

dry-run:
	ansible-playbook -i $(INVENTORY) playbooks/rollout.yml --check --diff

apply:
	ansible-playbook -i $(INVENTORY) playbooks/rollout.yml
