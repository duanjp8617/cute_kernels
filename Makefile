BUILD_DIR ?= build
CMAKE ?= cmake

COMPILE_MACROS := DEBUG PROFILE
CMAKE_MACRO_ARGS = $(foreach macro,$(COMPILE_MACROS),-D$(macro)=$(if $(filter $(macro),$(MAKECMDGOALS)),ON,OFF))

.PHONY: all configure clean $(COMPILE_MACROS)

all: configure
	$(CMAKE) --build $(BUILD_DIR)

configure:
	$(CMAKE) -S . -B $(BUILD_DIR) $(CMAKE_MACRO_ARGS)

clean: configure
	$(CMAKE) --build $(BUILD_DIR) --target clean

$(COMPILE_MACROS):
	@:

%: configure
	$(CMAKE) --build $(BUILD_DIR) --target $@

Makefile: ;
