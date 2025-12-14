FROM nginx:1.25

ARG APP_ENV=production
ARG CERT_DIR=/etc/nginx/ssl
ENV CERT_DIR=${CERT_DIR}

RUN if [ "$APP_ENV" = "development" ]; then \
        mkdir -p ${CERT_DIR} && \
        openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout ${CERT_DIR}/dev.key \
        -out ${CERT_DIR}/dev.crt \
        -subj "/CN=localhost"; \
    fi

EXPOSE 80 443