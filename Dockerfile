FROM alpine:latest

# Instala socat para criar o túnel TCP+SSL
RUN apk add --no-cache socat bash

# Variáveis de ambiente que você vai definir no Railway
ENV REMOTE_HOST=""
ENV REMOTE_PORT=""
ENV LOCAL_PORT=1433

# Comando para criar o túnel SSL -> TCP
CMD socat TCP-LISTEN:$LOCAL_PORT,fork,bind=0.0.0.0 SSL:$REMOTE_HOST:$REMOTE_PORT,verify=0
