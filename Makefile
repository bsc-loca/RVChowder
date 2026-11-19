# --- Source and output locations ---
ASMGEN_DIR := AsmGen
TESTS_JSON := tests.json
SRC_DIR    := $(ASMGEN_DIR)/output
BIN_DIR    := bin
COMMON_DIR := common
ENV_DIR    := env

# --- Toolchain ---
CC       := riscv64-unknown-elf-gcc
CFLAGS   := -march=rv64gc -mabi=lp64d -static -O2 -mcmodel=medany -fno-builtin-printf -DPREALLOCATE
LDFLAGS  := -nostartfiles --specs=picolibc.specs -T$(COMMON_DIR)/test.ld

DOTNET := dotnet

# --- Common sources/headers shared by every build ---
COMMON_SRCS := $(wildcard $(COMMON_DIR)/*.c) $(wildcard $(COMMON_DIR)/*.S)
CFLAGS      += -I$(COMMON_DIR)

# --- Env: headers only, no sources to compile ---
CFLAGS      += -I$(ENV_DIR)

# --- Discover subdirectories under SRC_DIR ---
SUBDIRS := $(notdir $(shell find $(SRC_DIR) -mindepth 1 -maxdepth 1 -type d 2>/dev/null))

# --- Final target list: bin/<dir>.riscv ---
TARGETS := $(foreach d,$(SUBDIRS),$(BIN_DIR)/$(d).riscv)

.PHONY: all build clean list check-dotnet generate

# 'all' first generates sources via dotnet, then re-invokes make
# so SUBDIRS/TARGETS are recomputed against the fresh output.
all: generate
	$(MAKE) build

build: $(TARGETS)

check-dotnet:
	@command -v $(DOTNET) >/dev/null 2>&1 || { \
		echo "Error: 'dotnet' is not installed or not on PATH."; \
		exit 1; \
	}

generate: check-dotnet
	cd $(ASMGEN_DIR) && $(DOTNET) build && $(DOTNET) run $(TESTS_JSON) && cd ..

# Generate a per-directory rule, since each target has a different
# set of source files (can't use a single pattern rule for this).
define BUILD_RULE
$(BIN_DIR)/$(1).riscv: $(wildcard $(SRC_DIR)/$(1)/*.c) $(wildcard $(SRC_DIR)/$(1)/*.S) $(COMMON_SRCS) | $(BIN_DIR)
	$(CC) $(CFLAGS) $$^ -o $$@ $(LDFLAGS)
endef

$(foreach d,$(SUBDIRS),$(eval $(call BUILD_RULE,$(d))))

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

clean:
	rm -f $(TARGETS)
	rmdir $(BIN_DIR) 2>/dev/null || true
	rm -rf $(ASMGEN_DIR)/bin $(ASMGEN_DIR)/output

list:
	@echo "Directories found:" $(SUBDIRS)
	@echo "Common sources:"    $(COMMON_SRCS)
	@echo "Targets to build:"  $(TARGETS)