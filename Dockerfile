FROM nginx:alpine
COPY almithaq-site.zip /tmp/site.zip
RUN mkdir /tmp/s && cd /tmp/s && unzip -q /tmp/site.zip \
 && mv /tmp/s/nginx.conf /etc/nginx/conf.d/default.conf \
 && rm -rf /usr/share/nginx/html && mv /tmp/s /usr/share/nginx/html \
 && chmod -R a+rX /usr/share/nginx/html && rm -f /tmp/site.zip \
 && nginx -t
EXPOSE 80
