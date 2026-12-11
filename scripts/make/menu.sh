#!/usr/bin/env bash
# Единое меню задач: инструмент → его действия. Дальше — меню нужной задачи.
# Переменные: TOOL (ansible|k8s|terraform), ACTION (действие инструмента) и
# переменные самих задач (HOST, GROUP, PLAYBOOK, ENV, RELEASE, MODULE...)
source "$(dirname "$0")/lib.sh"
scripts="$(dirname "$0")"

tool="$(choose "Инструмент" "${TOOL:-}" ansible k8s terraform)" || exit 1

case "$tool" in
	ansible)
		action="$(choose "Действие" "${ACTION:-}" playbook secrets)" || exit 1
		case "$action" in
			playbook) exec "$scripts/run-ansible-playbook.sh" ;;
			secrets) exec "$scripts/edit-ansible-secrets.sh" ;;
		esac
		;;
	k8s)
		action="$(choose "Действие" "${ACTION:-}" apply sync diff template destroy restore-db kubeconfig secrets)" || exit 1
		case "$action" in
			secrets) exec "$scripts/edit-k3s-secrets.sh" ;;
			*) ACTION="$action" exec "$scripts/do-k3s.sh" ;;
		esac
		;;
	terraform)
		# Действие спрашивается после модуля: набор зависит от модуля (import)
		exec "$scripts/do-terraform.sh"
		;;
esac
