# 1. Базовый образ: Python 3.12 slim (маленький, безопасный)
FROM python:3.12-slim
# Альтернативы: python:3.12-alpine (ещё меньше, но бывают проблемы с wheel-пакетами),
# или python:3.12 (полный, но большой). Slim – золотая середина.

# 2. Метаданные (полезно для идентификации образа)
LABEL maintainer="your.email@example.com"
LABEL description="Library service for DevOps exam"

# 3. Рабочая директория внутри контейнера
WORKDIR /app

# 4. Сначала копируем только файл зависимостей – это позволяет кешировать слой.
# Если зависимости не менялись, Docker переиспользует кеш.
COPY requirements.txt .

# 5. Устанавливаем зависимости. --no-cache-dir уменьшает размер образа.
# Альтернативы: pipenv, poetry – но для простоты pip.
RUN pip install --no-cache-dir -r requirements.txt

# 6. Копируем код приложения (этот слой будет пересобираться только при изменении app.py)
COPY app.py .

# 7. Создаём непривилегированного пользователя (безопасность: не запускаем от root)
RUN useradd --create-home appuser

# 8. Переключаемся на этого пользователя
USER appuser

# 9. Открываем порт 5000 (документация, реальная публикация через -p или compose)
EXPOSE 5000

# 10. Команда запуска
# Альтернативы: использовать gunicorn (для production), но по заданию достаточно python.
CMD ["python", "app.py"]
