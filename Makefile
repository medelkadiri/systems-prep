CC       := gcc
CFLAGS   := -std=c17 -Wall -Wextra -Werror -pedantic -g -O2
LDFLAGS  :=

.PHONY: fmt lint clean

fmt:
	find . -name '*.c' -o -name '*.h' | xargs clang-format -i

lint:
	find . -name '*.c' | xargs clang-tidy --

clean:
	find . -name '*.o' -o -name '*.d' -o -name '*.elf' -o -name '*.bin' | xargs rm -f
	rm -rf build/ out/
