CC := m68k-xelf-gcc
PYTHON ?= python3
TEST_JOBS ?= 4
TEST_TIMEOUT ?= 45
RUN68 := $(CURDIR)/tools/run68.exe
UPSTREAM ?= ../../sources/vim
CFLAGS := -m68000 -O2 -g -Wall -Wextra -ffunction-sections -fdata-sections
CPPFLAGS := -DHAVE_CONFIG_H -Ibuild/src -Ibuild/src/proto
LDFLAGS := -Wl,--gc-sections -Wl,-Map,build/vim.map
LDLIBS := -lm
.DEFAULT_GOAL := all
.PHONY: all run deploy deploy-runtime clean prepare check test
all: vim.x
build/sources.mk: prepare.py config.h os_x68k.h $(UPSTREAM)/src/vim.h
	$(PYTHON) prepare.py
-include build/sources.mk
OBJECTS := $(addprefix build/obj/,$(addsuffix .o,$(CORE_NAMES))) build/obj/pathdef.o build/obj/os_x68k.o
build/obj/%.o: build/src/%.c build/sources.mk
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
build/obj/pathdef.o: build/src/auto/pathdef.c build/sources.mk
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
build/obj/os_x68k.o: os_x68k.c build/sources.mk
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
vim.x: $(OBJECTS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)
tools/run68.exe: prepare_run68.py
	PATH=/mingw64/bin:/usr/bin:$PATH $(PYTHON) prepare_run68.py
run: vim.x tools/run68.exe
	$(RUN68) vim.x $(ARGS)
deploy: vim.x
	cp vim.x ../../shared/vim.x
deploy-runtime:
	$(PYTHON) deploy_runtime.py
prepare: build/sources.mk
check: vim.x tools/run68.exe
	$(PYTHON) tests/check.py
test: vim.x tools/run68.exe
	$(PYTHON) tests/upstream_tests.py --all --jobs $(TEST_JOBS) --timeout $(TEST_TIMEOUT)
clean:
	$(PYTHON) clean.py
-include $(OBJECTS:.o=.d)
