#!/usr/bin/env bash
# Справка по задачам: без параметров каждая показывает меню, любой пункт можно задать переменной
cat <<'HELP'
Главное меню — просто make: инструмент → действие → параметры.

  make                        меню                           TOOL=ansible|k8s|terraform
                              ansible: ACTION=playbook|secrets
                              k8s:     ACTION=apply|sync|diff|template|destroy|restore-db|kubeconfig|secrets
                              terraform: MODULE=<модуль> ACTION=plan|apply|import

Те же задачи напрямую (без параметров — меню задачи):

  make edit-ansible-secrets   секреты ansible-хоста          HOST=k3s
  make edit-k3s-secrets       секреты окружения k3s (SOPS)   ENV=prod|dev
  make run-ansible-playbook   ansible-плейбук                GROUP=vpn-server PLAYBOOK=deploy-xray-agent HOST=all|<хост>
                                                             ANSIBLE_ARGS="-e key=value"
  make do-k3s                 действие с кластером           ACTION=apply|sync|diff|template|destroy|restore-db|kubeconfig
                                                             ENV=prod|dev RELEASE=all|<релиз>
                                                             RELEASE_TIMEOUT=180 APP_VERSION=latest KUBE_USER=devops
  make do-terraform           terraform-модуль проекта       MODULE=<папка в terraform/> ACTION=plan|apply|import
HELP
