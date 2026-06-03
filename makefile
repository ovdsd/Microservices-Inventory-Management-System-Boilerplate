.PHONY: proto build run-user run-inventory run-gateway run-all clean test deps dev-setup

proto:
	@echo "Generating proto files..."
	protoc --proto_path=proto \
		--go_out=proto/protogen --go_opt=paths=source_relative \
		--go-grpc_out=proto/protogen --go-grpc_opt=paths=source_relative \
		proto/**/*.proto

build:
	@echo "Building services..."
	go build -o bin/user-service ./cmd/services/user
	go build -o bin/inventory-service ./cmd/services/inventory
	go build -o bin/gateway ./cmd/gateway

deps:
	@echo "Installing dependencies..."
	go mod tidy
	go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
	go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest

run-user:
	@echo "Starting user service..."
	go run ./cmd/services/user

run-inventory:
	@echo "Starting inventory service..."
	go run ./cmd/services/inventory

run-gateway:
	@echo "Starting gateway..."
	go run ./cmd/gateway

run-all:
	@echo "Starting all services with Docker..."
	docker-compose up --build

run-local:
	@echo "To run locally, use these commands in separate terminals:"
	@echo "Terminal 1: make run-user"
	@echo "Terminal 2: make run-inventory"
	@echo "Terminal 3: make run-gateway"

test:
	@echo "Testing endpoints..."
	curl -X POST http://localhost:8080/api/v1/auth/register \
		-H "Content-Type: application/json" \
		-d '{"username":"testuser","email":"test@example.com","password":"password123","firstname":"Test","lastname":"User","role_id":1}'
	@echo "\n"
	curl -X POST http://localhost:8080/api/v1/auth/login \
		-H "Content-Type: application/json" \
		-d '{"username":"testuser","password":"password123"}'

clean:
	@echo "Cleaning up..."
	rm -rf bin/
	docker-compose down -v
	docker system prune -f

dev-setup: deps proto build
	@echo "Development environment ready!"
