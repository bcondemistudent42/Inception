FROM alpine:3.24.4
RUN apk add nginx
WORKDIR /app
EXPOSE 80
COPY . .
CMD ["nginx", "-g", "daemon off;"]