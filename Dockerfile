FROM php:latest
WORKDIR /app
RUN apt-get update && apt-get install -y git curl zip unzip libzip-dev libpng-dev libonig-dev libxml2-dev libsqlite3-dev libicu-dev && rm -rf /var/lib/apt/lists/*
RUN docker-php-ext-configure intl && docker-php-ext-install pdo pdo_sqlite mbstring zip gd intl
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer
COPY . .
RUN composer install --no-dev --optimize-autoloader --no-interaction
RUN mkdir -p database && touch database/database.sqlite
RUN php artisan migrate --force
RUN php artisan db:seed --force || true
RUN php artisan config:cache && php artisan route:cache
RUN git config --global user.email "dev@example.com" && git config --global user.name "dev" && git init && git add -A && git commit -m "init" || true
EXPOSE 8000
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
