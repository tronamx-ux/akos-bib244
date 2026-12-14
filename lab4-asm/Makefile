CC = gcc
CFLAGS = -std=c17 -Wall -Wextra -g
ASFLAGS = --64 -g

.PHONY: all clean check
all: bin/sum bin/matrix

bin:
	mkdir -p $@

bin/sum: bin/sum.o
	$(LD) $< -o $@

bin/sum.o: part1/sum.s | bin
	$(AS) $(ASFLAGS) $< -o $@

bin/main.o: part2/main.c part2/diagonal.h | bin
	$(CC) $(CFLAGS) -c $< -o $@

bin/diagonal.o: part2/diagonal.s | bin
	$(AS) $(ASFLAGS) $< -o $@

bin/matrix: bin/main.o bin/diagonal.o
	$(CC) $(LDFLAGS) $^ -o $@

check: all
	python3 check.py

clean:
	rm -f bin/sum bin/matrix bin/sum.o bin/main.o bin/diagonal.o
