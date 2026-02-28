# Agent Context for Gogo Docker Dependencies

## Overview

Docker image containing database tooling for gogo-based projects. Used by `gogo-cli db generate` command.

## Included Tools

- **sqlboiler** - Go ORM generator from database schemas
- **sqlboiler-psql** - PostgreSQL driver for sqlboiler
- **sql-migrate** - SQL schema migration tool

## Docker Image

**Registry**: `ghcr.io/can3p/gogo-docker-deps`

**Tags**:
- `latest` - Most recent release
- `vX.Y.Z` - Specific version

## Build Arguments

- `SQLBOILER_VERSION` - SQLBoiler version (default: `v4.19.1`)
- `SQL_MIGRATE_VERSION` - sql-migrate version (default: `v1.7.1`)

## Usage

The image is primarily used by gogo-cli internally. Direct usage:

```bash
# Run sqlboiler
docker run --rm \
  -v $(pwd):/workspace \
  --network host \
  ghcr.io/can3p/gogo-docker-deps:latest \
  --add-panic-variants --no-hooks --no-tests --add-enum-types \
  -c sqlboiler.toml psql

# Run sql-migrate
docker run --rm \
  -v $(pwd):/workspace \
  --network host \
  --entrypoint sql-migrate \
  ghcr.io/can3p/gogo-docker-deps:latest \
  up -config=dbconfig.yml
```

## CI/CD

GitHub Actions workflow automatically builds and publishes to GHCR when:
- A new tag is pushed (e.g., `v1.0.0`)
- Manually triggered via workflow dispatch

Multi-architecture support: `linux/amd64`, `linux/arm64`

## File Structure

```
Dockerfile              - Multi-stage build for minimal image
.github/workflows/
  docker-publish.yml    - CI workflow for building and publishing
README.md               - User documentation
```
