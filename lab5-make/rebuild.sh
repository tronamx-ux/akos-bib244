#!/bin/sh
# Эксперимент в отдельном каталоге. Исходный проект не меняется.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cp -R src Makefile "$tmp/"
cd "$tmp"
export LC_ALL=C
make
make
stat -c '%n %s %y' bin/loop/*.o
cp -p bin/loop/main.o main.before
cp -p bin/loop/diagonal.o diagonal.before
sleep 1
sed -i 's/puts("Result:");/puts("Diagonals of the matrix:");/' src/main.c
make
stat -c '%n %s %y' bin/loop/*.o
if cmp -s main.before bin/loop/main.o; then exit 1; fi
cmp diagonal.before bin/loop/diagonal.o
./bin/loop/matrix 3 -5 9 42
make
