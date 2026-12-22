FROM alpine:3.24.4

RUN mkdir -p /usr/share/webapps/

RUN cd /usr/share/webapps/ \
    && wget https://wordpress.org/latest.tar.gz \
    && tar -xzvf latest.tar.gz && rm latest.tar.gz