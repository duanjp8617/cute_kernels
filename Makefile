BUILD_DIR ?= build
CMAKE ?= cmake

.PHONY: all configure clean

all: configure
	$(CMAKE) --build $(BUILD_DIR)

configure:
	$(CMAKE) -S . -B $(BUILD_DIR)

clean: configure
	$(CMAKE) --build $(BUILD_DIR) --target clean

%: configure
	$(CMAKE) --build $(BUILD_DIR) --target $@

Makefile: ;
