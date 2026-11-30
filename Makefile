CC := m68k-xelf-gcc
PYTHON ?= python3
TEST_JOBS ?= 8
TEST_TIMEOUT ?= 600
RUN68 := $(CURDIR)/tools/run68.exe
UPSTREAM ?= ../../sources/vim
CFLAGS := -m68000 -O2 -g -Wall -Wextra -finput-charset=UTF-8 -fexec-charset=UTF-8 -specs=vim-utf8.specs -ffunction-sections -fdata-sections
CPPFLAGS := -Ibuild/libiconv/include -DHAVE_CONFIG_H -Ibuild/src -Ibuild/src/proto
LDFLAGS := -Wl,--wrap=__divdf3 -Wl,--gc-sections -Wl,-Map,build/vim.map
LDLIBS := build/libiconv/lib/.libs/libiconv.a -lm
.DEFAULT_GOAL := all
.PHONY: all run deploy deploy-runtime clean prepare check test
NATIVE_HELPERS := tools/printf.x tools/cat.x tools/cp.x tools/mv.x
all: $(NATIVE_HELPERS) vim.x tools/diff.x build/runtime.stamp
build/sources.mk: prepare.py source_commit.py config.h os_x68k.h $(UPSTREAM)/src/vim.h
	$(PYTHON) prepare.py
-include build/sources.mk
OBJECTS := $(addprefix build/obj/,$(addsuffix .o,$(CORE_NAMES))) build/obj/pathdef.o build/obj/os_x68k.o
$(OBJECTS): Makefile vim-utf8.specs
build/obj/%.o: build/src/%.c build/sources.mk build/libiconv/lib/.libs/libiconv.a
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
build/obj/pathdef.o: build/src/auto/pathdef.c build/sources.mk build/libiconv/lib/.libs/libiconv.a
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
build/obj/os_x68k.o: os_x68k.c build/sources.mk build/libiconv/lib/.libs/libiconv.a
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
build/libiconv/lib/.libs/libiconv.a: prepare_iconv.py
	$(PYTHON) prepare_iconv.py
vim.x: $(OBJECTS) build/libiconv/lib/.libs/libiconv.a
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)
tools/run68.exe: prepare_run68.py source_commit.py
	PATH=/mingw64/bin:/usr/bin:$$PATH $(PYTHON) prepare_run68.py
tools/diff.x: diff_x68k.c prepare_diff.py
	$(PYTHON) prepare_diff.py
tools/printf.x: tools/printf.c
	$(CC) $(CFLAGS) -o $@ $<
tools/cat.x: tools/nativefs.c
	$(CC) $(CFLAGS) -o $@ $<
tools/cp.x tools/mv.x: tools/cat.x
	cp $< $@
run: vim.x tools/run68.exe
	$(RUN68) vim.x $(ARGS)
deploy: vim.x tools/diff.x $(NATIVE_HELPERS) deploy-runtime
	cp vim.x ../../shared/vim.x
	cp tools/diff.x $(NATIVE_HELPERS) ../../shared/BIN/
build/runtime.stamp: prepare_runtime.py runtime/syntax/help.vim runtime/syntax/helpcode.vim $(UPSTREAM)/runtime/autoload/getscript.vim $(UPSTREAM)/runtime/filetype.vim
	$(PYTHON) prepare_runtime.py
deploy-runtime: build/runtime.stamp
	$(PYTHON) deploy_runtime.py
prepare: build/sources.mk
check: vim.x tools/run68.exe
	$(PYTHON) tests/check.py
tools/lineflt.x: tests/lineflt.c
	$(CC) $(CFLAGS) -o $@ $<
test: tools/lineflt.x $(NATIVE_HELPERS) vim.x tools/run68.exe tools/diff.x build/runtime.stamp
	$(PYTHON) tests/upstream_tests.py --all --jobs $(TEST_JOBS) --timeout $(TEST_TIMEOUT)
clean:
	$(PYTHON) clean.py
-include $(OBJECTS:.o=.d)
