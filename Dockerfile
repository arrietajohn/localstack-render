FROM localstack/localstack:latest

# Solo habilitar los 6 servicios requeridos + ssm (demostracion de servicio individual)
ENV SERVICES=secretsmanager,kms,dynamodb,sns,sqs,s3,ssm
ENV STRICT_SERVICE_LOADING=1
ENV EAGER_SERVICE_LOADING=0
ENV SQS_ENDPOINT_STRATEGY=path
ENV SKIP_SSL_CERT_DOWNLOAD=1
ENV DISABLE_EVENTS=1
ENV DISABLE_CORS_CHECKS=1
ENV AWS_DEFAULT_REGION=us-east-1

COPY render-start.sh /usr/local/bin/render-start.sh
RUN chmod +x /usr/local/bin/render-start.sh

EXPOSE 10000

ENTRYPOINT ["/usr/local/bin/render-start.sh"]
