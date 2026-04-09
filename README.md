# @roastery-adapters/models

Prisma PostgreSQL adapter for the **Models** domain in the [Roastery CMS](https://github.com/roastery-cms) ecosystem — exposes a `modelsPrismaClient` via an [Elysia](https://elysiajs.com) plugin.

[![Checked with Biome](https://img.shields.io/badge/Checked_with-Biome-60a5fa?style=flat&logo=biome)](https://biomejs.dev)

## Overview

`@roastery-adapters/models` connects to a PostgreSQL database through Prisma and decorates your Elysia app with a ready-to-use `modelsPrismaClient`. It manages the Models domain schema:

- **ModelType** — categorization type with a dynamic `schema` field, unique name and slug.
- **Model** — data record associated with a `ModelType`, carrying a flexible `data` JSON field.

The package also ships shared Prisma utilities reusable by other adapters:

- **SafePrisma** — method decorator that catches Prisma errors and maps them to typed Roastery exceptions (`ResourceNotFoundException`, `ConflictException`, `ForeignDependencyConstraintException`).
- **prismaErrorManager** — standalone error mapper for use outside decorators.
- **DateTime helpers** — `parseIsoDateTimeToPrismaDateTime` and `parsePrismaDateTimeToISOString` for converting between ISO strings and Prisma `Date` objects.

## Technologies

| Tool | Purpose |
|------|---------|
| [Prisma](https://www.prisma.io) | ORM and database schema management |
| [@prisma/adapter-pg](https://github.com/prisma/prisma/tree/main/packages/adapter-pg) | PostgreSQL driver adapter for Prisma |
| [@roastery/barista](https://github.com/roastery-cms/barista) | Elysia plugin factory |
| [@roastery/terroir](https://github.com/roastery-cms/terroir) | Exception hierarchy |
| [Bun](https://bun.sh) | Runtime and package manager |
| [Knip](https://knip.dev) | Unused exports and dependency detection |
| [Husky](https://typicode.github.io/husky) + [commitlint](https://commitlint.js.org) | Git hooks and conventional commit enforcement |

## Installation

```bash
bun add @roastery-adapters/models
```

### Peer dependencies

```bash
bun add typescript tsup @types/bun --dev
```

### Local development (link)

```bash
# Inside the adapter directory
bun run setup  # builds and registers the link

# Inside your consuming project
bun link @roastery-adapters/models
```

## Usage

```typescript
import { modelsAdapter } from "@roastery-adapters/models/plugins";
import { Elysia } from "elysia";

const app = new Elysia()
  .use(await modelsAdapter(process.env.DATABASE_URL!))
  .get("/models", ({ modelsPrismaClient }) =>
    modelsPrismaClient.model.findMany()
  );
```

The plugin decorates the Elysia context with `modelsPrismaClient`, a fully connected `PrismaClient` instance scoped to the Models domain.

### SafePrisma decorator

```typescript
import { SafePrisma } from "@roastery-adapters/models/decorators";

class ModelRepository {
  @SafePrisma("ModelRepository")
  async findById(id: string) {
    return this.prisma.model.findUniqueOrThrow({ where: { id } });
  }
}
```

**Handled Prisma error codes:**

| Code | Exception |
|------|-----------|
| `P2025` | `ResourceNotFoundException` |
| `P2002` | `ConflictException` |
| `P2003` | `ForeignDependencyConstraintException` |

### DateTime helpers

```typescript
import {
  parseIsoDateTimeToPrismaDateTime,
  parsePrismaDateTimeToISOString,
} from "@roastery-adapters/models/helpers";

// ISO string -> Prisma Date
const prismaRecord = parseIsoDateTimeToPrismaDateTime({
  createdAt: "2025-01-01T00:00:00.000Z",
  updatedAt: null,
  name: "example",
});

// Prisma Date -> ISO string
const dto = parsePrismaDateTimeToISOString({
  createdAt: new Date(),
  updatedAt: null,
  name: "example",
});
```

## Database setup

```bash
# Run migrations and generate the Prisma client
bun run db:setup
```

## Development

```bash
# Build for distribution
bun run build

# Run tests
bun run test:unit

# Run tests with coverage
bun run test:coverage

# Check for unused exports and dependencies
bun run knip

# Full setup (build + bun link)
bun run setup
```

## License

MIT
