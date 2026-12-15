ARG BUILD_FROM=ghcr.io/home-assistant/amd64-base:latest

# Этап 1: Компиляция Go-бинарника (используем актуальную версию Go >= 1.27.5)
FROM golang:1.27-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o /pdb-print ./cmd/pdb-print

# Этап 2: Финальный образ на базе Home Assistant
FROM ${BUILD_FROM}
RUN apk add --no-cache poppler-utils ca-certificates

COPY --from=builder /pdb-print /usr/bin/pdb-print
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
