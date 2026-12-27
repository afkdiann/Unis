CC=cc 
CFLAGS=-std=c17 -Wall -Wextra -Werror -g -O0

say:
	$(CC) $(CFLAGS) src/main.c src/say.c -o say

.PHONY: build test-say clean
build: clean say

test-say:
	./say > result.txt
	cmp tests/regression/no_arg.txt result.txt

	./say hello > result.txt
	cmp tests/regression/one_arg.txt result.txt

	./say hello world! > result.txt
	cmp tests/regression/two_args.txt result.txt

clean:
	rm -rf say say.dSYM result.txt