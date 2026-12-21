FROM alpine:3.24.4
RUN apk add --no-cache nginx openssl
COPY conf/nginx.conf /etc/nginx/nginx.conf
RUN mkdir -p /etc/nginx/ssl

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx.key \
  -out /etc/nginx/ssl/nginx.crt \
  -subj "/CN=localhost"
  
COPY mysite /var/www/html


EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]