CC = gcc
CFLAGS = -std=c17 -Wall -Wextra -g
ASFLAGS = --64 -g
SRC = src
BIN = bin
NAME = matrix
METHOD ?= loop
ARGS ?= 4 -5 9 42

ifneq ($(METHOD),loop)
ifneq ($(METHOD),rows)
$(error METHOD must be loop or rows)
endif
endif

DIR := $(BIN)/$(METHOD)
PROGRAM := $(DIR)/$(NAME)
C_FILES := $(wildcard $(SRC)/*.c)
ASM_FILES := $(wildcard $(SRC)/$(METHOD)/*.s)
C_OBJ := $(patsubst $(SRC)/%.c,$(DIR)/%.o,$(C_FILES))
ASM_OBJ := $(patsubst $(SRC)/$(METHOD)/%.s,$(DIR)/%.o,$(ASM_FILES))

.PHONY: all run clean check
all: $(PROGRAM)

$(PROGRAM): $(C_OBJ) $(ASM_OBJ)
	$(CC) $(LDFLAGS) $^ -o $@

$(DIR)/%.o: $(SRC)/%.c Makefile | $(DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@

$(DIR)/%.o: $(SRC)/$(METHOD)/%.s Makefile | $(DIR)
	$(AS) $(ASFLAGS) $< -o $@

$(DIR):
	mkdir -p $@

-include $(C_OBJ:.o=.d)

run: $(PROGRAM)
	./$(PROGRAM) $(ARGS)

check:
	$(MAKE) METHOD=loop all
	$(MAKE) METHOD=rows all
	python3 check.py $(BIN)/loop/$(NAME) $(BIN)/rows/$(NAME)

clean:
	rm -f $(foreach m,loop rows,$(BIN)/$(m)/*.o $(BIN)/$(m)/*.d $(BIN)/$(m)/$(NAME))
