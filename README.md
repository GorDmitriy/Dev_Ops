# Momo Store aka Пельменная №2

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

Описание проекта

Momo Store — это веб-приложение интернет-магазина, состоящее из frontend и backend.

Приложение развёрнуто в Kubernetes и поставляется с использованием Helm chart.
Реализован полный CI/CD цикл: от тестирования до автоматического деплоя.

Архитектура

Система состоит из следующих компонентов:

Frontend — веб-интерфейс пользователя (Vue.js, Nginx)
Backend — API приложения (Go)
Kubernetes — среда выполнения
Helm — пакетирование и деплой приложения
GitLab CI/CD — автоматизация сборки и деплоя

Дополнительно:

Используется Ingress для доступа извне
Настроен HorizontalPodAutoscaler (HPA) для backend
Применены ресурсы (requests/limits)
Доступ к приложению

Приложение доступно по адресу:

http://momo.111.88.247.168.nip.io

Развёртывание приложения
Через Helm
helm upgrade --install momo-store ./deploy/helm/momo-store -n momo
Проверка
kubectl get pods -n momo
kubectl get svc -n momo
kubectl get ingress -n momo
kubectl get hpa -n momo
CI/CD Pipeline

В проекте реализован GitLab CI/CD pipeline со следующими стадиями:

1. Test
Запуск тестов backend:
go test -v ./...
2. Build
Сборка Docker-образов:
backend
frontend
Используется Kaniko (без Docker daemon)
3. Deploy
Деплой в Kubernetes с помощью Helm:
helm upgrade --install momo-store ...
Безопасность
Используется отдельный ServiceAccount для деплоя
Настроены RBAC права только на namespace momo
Kubeconfig передаётся через GitLab CI/CD переменные
Секреты не хранятся в репозитории
Структура репозитория
momo-store/
├── backend/                # исходный код backend
├── frontend/               # исходный код frontend
├── deploy/
│   ├── helm/
│   │   └── momo-store/     # Helm chart приложения
│   └── runner-rbac.yaml
├── infrastructure/         # (инфраструктура, при наличии)
└── README.md
Масштабирование

Для backend настроен HorizontalPodAutoscaler:

minReplicas: 2
maxReplicas: 5
target CPU: 70%
Контейнеризация
Backend
Go приложение
собирается в Docker-образ
Frontend
статический сайт
раздаётся через Nginx
Принятые решения
Использование Kaniko вместо Docker в CI
Разделение pipeline на test/build/deploy
Деплой через Helm chart
Ограничение прав через RBAC
Требования для запуска
Kubernetes кластер
kubectl
Helm
доступ к GitLab Container Registry
