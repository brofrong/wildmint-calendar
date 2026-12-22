# wildmint-back

Production-сервер: раздаёт собранный фронтенд и SSR-обработчик TanStack Start.

## Запуск

Сначала соберите фронтенд:

```sh
bun --filter wildmint-front build
```

Затем запустите сервер:

```sh
bun --filter wildmint-back start
```

Или соберите один исполняемый файл с сервером, SSR, статикой и миграциями (так собирается Docker-образ):

```sh
bun run --cwd apps/wildmint-back build:bin   # apps/wildmint-back/dist/wildmint
```

Сервер слушает порт `3000` (или `PORT` из окружения).
