CC=cc 
CFLAGS=-std=c17 -Wall -Wextra -Werror -O0

say:
	$(CC) $(CFLAGS) src/main.c src/say.c -o say

.PHONY: build clean
build: say

clean:
	rm -rf say