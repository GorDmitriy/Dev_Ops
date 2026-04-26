# Momo Store aka Пельменная №2

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

# Momo Store (Пельменная №2)

Веб-приложение интернет-магазина с полным CI/CD циклом и развёртыванием в Kubernetes.

---

## Описание проекта

**Momo Store** — это приложение, состоящее из:

* Backend — API на Go
* Frontend — Vue.js + Nginx
* Kubernetes — среда выполнения
* Helm — управление деплоем
* GitLab CI/CD — автоматизация сборки и доставки

Приложение полностью контейнеризировано и разворачивается в Kubernetes.

---

## Доступ к приложению

http://momo.111.88.247.168.nip.io

---

## Архитектура

```text
Frontend (Vue + Nginx)
        ↓
Ingress (NGINX)
        ↓
Backend (Go API)
        ↓
Kubernetes Cluster
```

---

## CI/CD Pipeline

Pipeline состоит из 3 стадий:

### Test

* Запуск тестов backend:

```bash
go test ./...
```

### Build

* Сборка Docker-образов:

  * backend
  * frontend
* Используется **Kaniko** (без Docker daemon)

### Deploy

* Деплой через Helm:

```bash
helm upgrade --install momo-store ./deploy/helm/momo-store -n momo
```

---

## Kubernetes ресурсы

В проекте используются:

* Deployment (backend, frontend)
* Service
* Ingress
* HorizontalPodAutoscaler (HPA)
* Requests / Limits ресурсов

---

## Helm Chart

Расположение:

```bash
deploy/helm/momo-store
```

Содержит:

* Chart.yaml
* values.yaml
* templates/

---

## Масштабирование

Для backend настроен HPA:

* minReplicas: 2
* maxReplicas: 5
* target CPU: 70%

---

## Безопасность

* Используется RBAC для GitLab Runner
* Деплой выполняется через ServiceAccount
* Kubeconfig передаётся через CI/CD переменные
* Секреты не хранятся в репозитории

---

## Структура репозитория

```text
momo-store/
├── backend/              # backend (Go)
├── frontend/             # frontend (Vue)
├── deploy/
│   ├── helm/             # Helm chart
│   └── runner-rbac.yaml  # RBAC для CI/CD
├── infrastructure/       # инфраструктура (опционально)
├── .gitlab-ci.yml        # CI/CD pipeline
└── README.md
```

---

## Развёртывание вручную

```bash
kubectl create namespace momo

helm upgrade --install momo-store ./deploy/helm/momo-store -n momo
```

Проверка:

```bash
kubectl get pods -n momo
kubectl get svc -n momo
kubectl get ingress -n momo
kubectl get hpa -n momo
```

---

## Результат

* CI/CD pipeline полностью работает
* Приложение автоматически деплоится
* Доступно через Ingress
* Поддерживает авто-масштабирование

---

## Примечание

Проект реализован в рамках дипломной работы DevOps.

Ссылка на другой MR: https://gitlab.praktikum-services.ru/std-ext-021-22/momo-store/-/merge_requests/1/diffs
