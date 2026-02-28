FROM golang:1.23-alpine AS builder

ARG SQLBOILER_VERSION=v4.19.1
ARG SQL_MIGRATE_VERSION=v1.7.1

RUN apk add --no-cache git

RUN go install github.com/volatiletech/sqlboiler/v4@${SQLBOILER_VERSION} && \
    go install github.com/volatiletech/sqlboiler/v4/drivers/sqlboiler-psql@${SQLBOILER_VERSION} && \
    go install github.com/rubenv/sql-migrate/...@${SQL_MIGRATE_VERSION}

FROM alpine:3.20

RUN apk add --no-cache ca-certificates

COPY --from=builder /go/bin/sqlboiler /usr/local/bin/
COPY --from=builder /go/bin/sqlboiler-psql /usr/local/bin/
COPY --from=builder /go/bin/sql-migrate /usr/local/bin/

WORKDIR /workspace

ENTRYPOINT ["sqlboiler"]
