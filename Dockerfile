FROM httpd:latest
COPY index.html /usr/local/apache2/htdocs/index.html
RUN sed -i 's/Listen 80/Listen 8084/' /usr/local/apache2/conf/httpd.conf && \
    sed -i 's/:80/:8084/' /usr/local/apache2/conf/httpd.conf

EXPOSE 8084

CMD ["httpd-foreground"]
