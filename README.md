# Docker Files for Laravel

A collection of ready-to-use Docker configuration files for running a Laravel application with Nginx, MySQL, and phpMyAdmin.

## What's Included

- **Dockerfile** — Builds a PHP-FPM image with the extensions and tools Laravel needs (Composer, PDO, MySQL client, etc.)
- **docker-compose.yml** — Spins up the full stack: Laravel app, Nginx web server, MySQL database, and phpMyAdmin
- **nginx/** — Nginx server configuration for serving the Laravel app
- **docker-entrypoint.sh** — Startup script that runs when the app container launches
- **.dockerignore** — Files and folders excluded from the Docker build context

## Services

| Service    | Description              | Port |
|------------|---------------------------|------|
| app        | Laravel (PHP-FPM)          | -    |
| nginx      | Web server                 | 8000 |
| mysql      | Database                   | 3306 |
| phpmyadmin | Database management UI     | 8080 |

## How to Use

1. Copy these files into your Laravel project root (same folder as `artisan`)
2. Make sure you have a `.env` file with your database credentials
3. Build and start the containers:
```bash
   docker-compose up --build -d
```
4. Visit your app at [http://localhost:8000](http://localhost:8000)
5. Visit phpMyAdmin at [http://localhost:8080](http://localhost:8080)

## Stopping the Containers

```bash
docker-compose down
```

## Notes

- Database data is stored in a Docker volume (`mysql_data`), so it persists even if you stop/remove the containers.
- Update the MySQL credentials in `docker-compose.yml` and your `.env` file to match before running in production.
