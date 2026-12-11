FROM alpine:3.24.4
RUN apk add --no-cache nginx curl
COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY mysite /var/www/html
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]