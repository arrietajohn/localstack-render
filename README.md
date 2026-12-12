# LocalStack Community on Render

Web Service de LocalStack Community (`localstack/localstack:4.14.0`) desplegado en Render con únicamente los siguientes servicios AWS habilitados (`STRICT_SERVICE_LOADING=1`):

- `secretsmanager`
- `kms`
- `dynamodb`
- `sns`
- `sqs`
- `s3`

## Uso desde local con AWS CLI

```bash
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=https://<tu-servicio>.onrender.com
```

Para S3, asegúrate de usar `path-style` en `~/.aws/config`:

```ini
[profile localstack]
region = us-east-1
s3 =
    addressing_style = path
```
