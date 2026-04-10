# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.0.4]

### Changed

- Translate CHANGELOG entries to English
- Update Biome schema to 2.4.11

## [0.0.3]

### Added

- `description` field on `ModelType` Prisma model

## [0.0.2]

### Changed

- Build now emits ESM only (dropped CJS output)

### Added

- `@prisma/client` as an explicit dependency

## [0.0.1]

### Added

- `connectPrisma` — PostgreSQL connection factory using `@prisma/adapter-pg` with `DatabaseUnavailableException` on failure
- `modelsAdapter` — Elysia plugin (via `@roastery/barista`) that decorates the context with `modelsPrismaClient`
- `SafePrisma` — method decorator that maps Prisma error codes (`P2025`, `P2002`, `P2003`) to typed Roastery exceptions
- `prismaErrorManager` — standalone error handler for Prisma operations outside decorators
- `parseIsoDateTimeToPrismaDateTime` — converts ISO string dates to Prisma `Date` objects
- `parsePrismaDateTimeToISOString` — converts Prisma `Date` objects back to ISO strings
- Prisma schema with `ModelType` (name, slug, schema) and `Model` (data JSON, relation to `ModelType`)
