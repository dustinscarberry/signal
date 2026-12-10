FROM dustinscarberry/symfony:php8.5

# set workdir
WORKDIR /var/www/html

# copy app files to /var/www
COPY --chown=www-data:www-data . /var/www/html

# build app dependencies
RUN apk upgrade && apk add --no-cache yarn && \
  composer i --no-scripts && \
  yarn install --immutable && \
  yarn prod && \
  apk del yarn && \
  rm -rf node_modules .yarn package.json yarn.lock assets symfony.lock composer.lock .yarnrc.yml .babelrc webpack.config.mjs tsconfig.json

EXPOSE 80
