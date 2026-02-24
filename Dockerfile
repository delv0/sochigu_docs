FROM nginx:alpine

# Удаляем дефолтный конфиг
RUN rm /etc/nginx/conf.d/default.conf

# Копируем наш конфиг
COPY nginx.conf /etc/nginx/conf.d/sochigu-docs.conf

# Копируем собранное приложение
COPY dist/ /usr/share/nginx/html/docs/

EXPOSE 80
