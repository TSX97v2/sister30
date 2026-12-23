# История жизни: 30 лет

## Быстрый запуск на macOS

Откройте папку `frontend/` и запустите `start.sh`, либо дважды откройте `frontend/index.html`.

Сайт работает напрямую через протокол `file://`, сервер и сборщик не нужны.

## Как заменить тексты

Все 31 записи находятся в `frontend/timeline-data.js`.
Для каждого года можно изменить `title`, `summary`, `story`, `note`, `tags` и `photos`.

## Как добавить фотографии

Положите изображения в `frontend/photo/`:

```text
./photo/0_1.jpg
./photo/17_1.jpg
./photo/17_2.jpg
./photo/30_1.jpg
```

Затем пропишите нужные пути в массиве `photos` соответствующего года:

```javascript
"photos": [
  { "src": "./photo/17_1.jpg", "caption": "Выпускной" }
]
```