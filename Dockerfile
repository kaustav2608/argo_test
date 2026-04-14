FROM nginx:latest

WORKDIR /app

COPY *.html /usr/share/nginx/html

EXPOSE 8032

CMD ["nginx", "-g", "daemon off;"]
