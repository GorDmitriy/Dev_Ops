# Momo Store aka Пельменная №2

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

## Описание проекта

Momo Store — веб-приложение интернет-магазина, состоящее из frontend и backend.
Приложение развёрнуто в Kubernetes и публикуется с использованием Helm chart.

Проект включает:
- frontend
- backend
- Kubernetes deployment
- Helm chart для публикации приложения
- HorizontalPodAutoscaler для backend

---

## Архитектура проекта

Состав приложения:
- **Frontend** — пользовательский веб-интерфейс
- **Backend** — API приложения
- **Kubernetes** — среда выполнения
- **Helm** — средство пакетирования и публикации Kubernetes-ресурсов
- **GitLab** — хранение кода и CI/CD

---

## Структура репозитория

```text
momo-store/
├── backend/                  # исходный код backend
├── frontend/                 # исходный код frontend
├── deploy/
│   └── helm/
│       └── momo-store/       # Helm chart приложения
│           ├── Chart.yaml
│           ├── values.yaml
│           └── templates/
└── README.md