# Go Microservices Boilerplate

A production-ready Go microservices boilerplate using gRPC for inter-service communication, Gin for the HTTP API gateway, PostgreSQL with GORM, and Redis for caching.

## Architecture

```
├── cmd/
│   ├── gateway/          # HTTP API Gateway (Gin)
│   └── services/         # gRPC service entry points
│       ├── user/         # User service (port 50051)
│       └── inventory/    # Inventory service (port 50052)
├── config/               # Configuration (env, Redis)
├── internal/
│   ├── database/         # DB connection, models, migrations
│   ├── gateway/
│   │   ├── clients/      # gRPC client connections
│   │   ├── handlers/     # HTTP handlers (Gin)
│   │   └── middleware/   # JWT auth, CORS, rate limiting
│   ├── services/
│   │   ├── user/         # User service gRPC handlers
│   │   └── inventory/    # Inventory service gRPC handlers
│   └── utils/            # JWT utilities
├── proto/                # Protocol Buffer definitions
│   ├── user/
│   ├── inventory/
│   ├── pos/
│   ├── commissions/
│   ├── analytics/
│   └── protogen/         # Generated Go code from protos
├── makefile
├── go.mod
└── .env.example
```

## Services

| Service     | Port  | Description                          |
|-------------|-------|--------------------------------------|
| Gateway     | 8080  | HTTP API Gateway                     |
| User        | 50051 | Auth, users, employees, roles        |
| Inventory   | 50052 | Products, stock, warehouses, suppliers |
| POS         | 50053 | Point of sale (proto defined)        |
| Commissions | 50054 | Commission calculations (proto defined) |

## Prerequisites

- Go 1.24+
- PostgreSQL
- Redis
- Protocol Buffers compiler (`protoc`)

## Quick Start

```bash
# 1. Clone and setup environment
cp .env.example .env
# Edit .env with your database/redis credentials

# 2. Install dependencies
make deps

# 3. Generate protobuf code
make proto

# 4. Build all services
make build

# 5. Run services (each in a separate terminal)
make run-gateway
make run-user
make run-inventory
```

## API Endpoints

### Public
- `POST /api/v1/auth/login` - Authenticate user
- `POST /api/v1/auth/register` - Register new user

### Protected (requires Bearer token)
- `GET/PUT /api/v1/users/:id` - User management
- `GET/POST/PUT /api/v1/employees` - Employee management
- `GET/POST /api/v1/roles` - Role management
- `GET/POST/PUT /api/v1/inventory/products` - Product management
- `GET/POST /api/v1/inventory/stocks/*` - Stock operations
- `GET/POST /api/v1/inventory/warehouses` - Warehouse management
- `GET/POST /api/v1/inventory/suppliers` - Supplier management
- `GET/POST /api/v1/inventory/product-types` - Product type management

### Health
- `GET /health` - Basic health check
- `GET /health/detailed` - Detailed service health

## Tech Stack

- **Go** - Language
- **Gin** - HTTP framework
- **gRPC** - Inter-service communication
- **GORM** - ORM for PostgreSQL
- **Redis** - Caching
- **JWT** - Authentication
- **Protocol Buffers** - Service definitions

## License

MIT
