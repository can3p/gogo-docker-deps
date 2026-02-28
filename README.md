# Gogo Docker Dependencies

A minimal Docker image containing [SQLBoiler](https://github.com/volatiletech/sqlboiler) and [sql-migrate](https://github.com/rubenv/sql-migrate) for ORM code generation from PostgreSQL schemas.

## Included Tools

- **sqlboiler** - Go ORM generator that creates type-safe models from database schemas
- **sqlboiler-psql** - PostgreSQL driver for sqlboiler
- **sql-migrate** - SQL schema migration tool

## Usage

### Pull the image

```bash
docker pull ghcr.io/can3p/gogo-docker-deps:latest
```

### Generate models

```bash
docker run --rm \
  -v $(pwd):/workspace \
  --network host \
  ghcr.io/can3p/gogo-docker-deps:latest \
  --add-panic-variants --no-hooks --no-tests --add-enum-types \
  -c sqlboiler.toml psql
```

### Run migrations

```bash
docker run --rm \
  -v $(pwd):/workspace \
  --network host \
  --entrypoint sql-migrate \
  ghcr.io/can3p/gogo-docker-deps:latest \
  up -config=dbconfig.yml
```

## Building Locally

```bash
docker build -t gogo-docker-deps .
```

### Custom versions

```bash
docker build \
  --build-arg SQLBOILER_VERSION=v4.19.1 \
  --build-arg SQL_MIGRATE_VERSION=v1.7.1 \
  -t gogo-docker-deps .
```

## CI/CD

The image is automatically built and published to GitHub Container Registry when:
- A new tag is pushed (e.g., `v1.0.0`)
- Manually triggered via workflow dispatch

## License

MIT
