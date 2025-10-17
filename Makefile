APP_NAME := app
BIN_DIR := bin
BUILD_DIR := $(BIN_DIR)

.PHONY: all build run test clean

all: build

build:
	@mkdir -p $(BUILD_DIR)
	@echo "Building $(APP_NAME)..."
	@go build -o $(BUILD_DIR)/$(APP_NAME) ./cmd/$(APP_NAME)
	@echo "Built $(BUILD_DIR)/$(APP_NAME)"

run: build
	@$(BUILD_DIR)/$(APP_NAME)

test:
	@go test ./...

clean:
	@rm -rf $(BUILD_DIR)
	@go clean