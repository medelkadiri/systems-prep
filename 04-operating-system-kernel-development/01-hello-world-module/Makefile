obj-m += hello.o	

MOK_DIR ?= $(HOME)/mok-keys
HASH	?= sha512

all: modules sign

modules:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules

# Secure Boot requires signed modules, and rebuilding strips the signature. 
# Skipped when no key is present. Setup: ../SIGNING.md
sign:
	@if [ -f "$(MOK_DIR)/MOK.priv" ]; then \
		echo "  SIGN	hello.ko"; \
		sudo /lib/modules/$(shell uname -r)/build/scripts/sign-file \
		$(HASH) $(MOK_DIR)/MOK.priv \
		$(MOK_DIR)/MOK.der hello.ko; \
	else \
		echo "  SKIP	signing (no key in $(MOK_DIR)) - see ../SIGNING.md"; \
	fi

clean:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) clean

.PHONY: all modules sign clean
