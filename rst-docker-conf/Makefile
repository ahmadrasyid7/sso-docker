rst-php:
	docker run -it --name rst-php \
		--network rst-network \
		--network-alias rst-php \
		-v $PWD:/var/www/idp-local.rschooltoday.test/httpdocs \
		-w /var/www \
		-d php:8.0.30-fpm-alpine
	docker exec -it rst-php curl -sSLf -o /usr/local/bin/install-php-extensions https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions
	docker exec -it rst-php chmod +x /usr/local/bin/install-php-extensions
	docker exec -it rst-php install-php-extensions pdo_mysql mysqli intl
	docker exec -it rst-php curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

rst-nginx:
	docker run -it --name rst-nginx \
		--network rst-network \
		--network-alias rst-nginx \
		-p 80:80 \
		-v $PWD:/var/www/idp-local.rschooltoday.test/httpdocs \
		-w /var/www \
		-d nginx:1.25.1-apline
	docker cp ./nginx-idp-local.conf rst-nginx:/etc/nginx/conf.d
	docker exec -it rst-nginx nginx -t
	docker exec -it rst-nginx nginx -s reload

rst-mysql:
	docker run -it --name rst-mysql \
		--network rst-mysql \
		--network-alias rst-mysql \
		-p 3307:3306 \
		-e MYSQL_ROOT_PASSWORD=secret \
		-v rst-data:/var/lib/mysql \
		-d mysql:latest
