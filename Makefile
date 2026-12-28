CC=cc 

CFLAGS=-std=c17 -Wall -Wextra -Werror -g -O0

CRITERION=$(shell pkg-config --cflags --libs criterion)

SRC=say.c

say:
	$(CC) $(CFLAGS) src/main.c src/say.c -o say

.PHONY: build test test-say clean
build: clean say

test: build
	$(CC) $(CFLAGS) tests/unit/*.c src/$(SRC) $(CRITERION) -o test_runner
	./test_runner --verbose

test-say:
	./say > result.txt
	cmp tests/regression/no_arg.txt result.txt

	./say hello > result.txt
	cmp tests/regression/one_arg.txt result.txt

	./say hello world! > result.txt
	cmp tests/regression/two_args.txt result.txt

clean:
	rm -rf say test_runner *.dSYM result.txt