.PHONY: all check clean
all check clean:
	$(MAKE) -C lab4-asm $@
	$(MAKE) -C lab5-make $@
