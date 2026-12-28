# Makefile for local development, linting, and multi-architecture compilation

CLI := ./bin/arduino-cli
LINT := ./bin/arduino-lint
SKETCH_DIR := examples
AVR_FQBN := arduino:avr:uno
ESP32_FQBN := esp32:esp32:esp32

.PHONY: setup lint compile-avr compile-esp32 compile-all clean help

setup: ## Install arduino-cli, arduino-lint, and required cores locally in ./bin
	@mkdir -p bin
	@curl -fsSL https://raw.githubusercontent.com/arduino/arduino-cli/master/install.sh | BINDIR=./bin sh
	@curl -fsSL https://raw.githubusercontent.com/arduino/arduino-lint/main/etc/install.sh | BINDIR=./bin sh
	$(CLI) config init --overwrite
	$(CLI) config set board_manager.additional_urls https://espressif.github.io/arduino-esp32/package_esp32_index.json

	$(CLI) core update-index
	$(CLI) core install arduino:avr
	$(CLI) core install esp32:esp32

lint: ## Run arduino-lint in strict compliance mode
	$(LINT) --compliance strict .

compile-avr: ## Compile all examples for AVR (Arduino Uno)
	@for sketch in $(SKETCH_DIR)/*/*.ino; do \
		echo "Compiling $$sketch for $(AVR_FQBN)..."; \
		$(CLI) compile --fqbn $(AVR_FQBN) --library . "$$sketch" || exit 1; \
	done

compile-esp32: ## Compile all examples for ESP32
	@for sketch in $(SKETCH_DIR)/*/*.ino; do \
		echo "Compiling $$sketch for $(ESP32_FQBN)..."; \
		$(CLI) compile --fqbn $(ESP32_FQBN) --library . "$$sketch" || exit 1; \
	done

compile-all: compile-avr compile-esp32 ## Compile all examples for all supported architectures

clean: ## Remove local tools and temporary build artifacts
	rm -rf ./bin build/ .arduino15/

help: ## Display available Makefile targets
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'
