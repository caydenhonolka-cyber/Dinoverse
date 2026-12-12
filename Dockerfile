FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
COPY "Dinoverse-2.0-Source (1).zip" /tmp/app.zip
RUN unzip /tmp/app.zip -d /tmp/extracted && \
    cp -r /tmp/extracted/dino-run/* /usr/share/nginx/html/ && \
    rm -rf /tmp/app.zip /tmp/extracted
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
