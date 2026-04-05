# Loan Service API — Автоматизация тестирования на Karate

Набор black-box API-тестов для бэкенда Loan Service на основе **Karate + JUnit 5 + Java 17**.

## Предварительные требования

- Java 17+
- Maven 3.8+
- Loan Service API запущен по адресу `http://localhost:8080`

## Структура проекта

```
loan-service-karate-tests/
├── pom.xml
├── README.md
└── src/test/
    ├── java/loanservice/
    │   ├── runner/
    │   │   └── LoanServiceRunnerTest.java      # JUnit 5 раннер
    │   ├── auth/
    │   │   ├── auth.feature                     # Регистрация + логин клиента
    │   │   ├── login-client.feature             # Валидация логина клиента
    │   │   ├── login-manager.feature            # Логин менеджера
    │   │   └── login-admin.feature              # Логин администратора
    │   ├── client/
    │   │   ├── create-application.feature       # Создание заявки → 201, статус NEW
    │   │   ├── get-application-by-id.feature    # Получение по ID
    │   │   ├── get-my-applications.feature      # Список своих заявок с пагинацией
    │   │   ├── cancel-application.feature       # Отмена своей заявки
    │   │   ├── get-latest-decision.feature      # Получение решения после асинхронной обработки
    │   │   └── get-decision-history.feature     # Получение истории решений
    │   ├── manager/
    │   │   ├── get-all-applications.feature     # Список + фильтрация по статусу
    │   │   ├── manual-decision.feature          # Ручное одобрение/отклонение
    │   │   └── issue-loan.feature               # Выдача одобренного кредита
    │   ├── async/
    │   │   └── async-loan-flow.feature          # E2E асинхронный поток: создание → опрос → решение
    │   ├── negative/
    │   │   ├── invalid-login.feature            # Неверные учётные данные → 401
    │   │   ├── no-token.feature                 # Без заголовка авторизации → 401
    │   │   ├── invalid-token.feature            # Поддельный JWT → 401
    │   │   ├── client-access-manager.feature    # RBAC: клиент → 403
    │   │   └── invalid-payload.feature          # Валидация → 400
    │   ├── smoke/
    │   │   └── health-check.feature             # /actuator/health → UP
    │   └── util/
    │       └── common.feature                   # Переиспользуемые хелперы авторизации
    └── resources/
        ├── karate-config.js                     # Глобальная конфигурация
        └── test-data/
            ├── approved-loan.json
            ├── rejected-low-income-loan.json
            ├── manual-review-loan.json
            └── invalid-loan.json
```

## Как запустить

### Запуск всех тестов
```bash
.\mvnw.cmd clean test
```

### Запуск конкретного feature-файла
```bash
.\mvnw.cmd test -Dkarate.options="classpath:loanservice/async/async-loan-flow.feature"
```

### Запуск по тегу (если теги добавлены)
```bash
.\mvnw.cmd test -Dkarate.options="--tags @smoke"
```

### Переопределение базового URL
```bash
.\mvnw.cmd clean test -DbaseUrl=http://my-server:9090
```

Или через переменную окружения:
```bash
set BASE_URL=http://my-server:9090
.\mvnw.cmd clean test
```

## Отчёты

Karate автоматически генерирует HTML-отчёты после каждого запуска:

```
target/karate-reports/karate-summary.html
```

Откройте этот файл в браузере для просмотра детальных результатов по каждому feature/сценарию.

## Покрытые сценарии

| Область | Сценарии |
|---------|----------|
| Smoke | Проверка здоровья (`/actuator/health`) |
| Авторизация | Регистрация клиента, логин клиента/менеджера/администратора |
| API клиента | Создание заявки, получение по ID, список своих, отмена, получение решения, история решений |
| API менеджера | Список всех заявок, фильтрация по статусу, ручное решение, выдача кредита |
| Асинхронный поток | Создание → опрос статуса → проверка решения (одобрено, отклонено, пограничные профили) |
| Негативные | Неверный логин, без токена, поддельный токен, RBAC (клиент→менеджер), невалидные данные |

## Ключевые проектные решения

- **Переиспользуемая авторизация**: `common.feature` предоставляет вызываемые сценарии для регистрации, логина и комбинированных потоков
- **Динамический клиент**: каждый запуск тестов генерирует уникальное имя пользователя клиента во избежание конфликтов
- **Асинхронный опрос**: используется `retry until` из Karate для опроса статуса заявки
- **Условное выполнение**: тесты менеджера используют `karate.abort()` для корректного пропуска при невыполненных предусловиях
- **Без модификации бэкенда**: это чисто black-box тестовый проект
