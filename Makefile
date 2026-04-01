CC = gcc

CFLAGS = -Wall -Werror -Include

all: my_app

my_app: src/main.o src/my_lib.o
	$(CC) src/main.o src/my_lib.o -o my_app

src/main.o: src/main.c include/my_lib.h
	$(CC) $(CFLAGS) -c src/main.c -o src/main.o

src/my_lib.o: src/my_lib.c include/my_lib.h
	$(CC) $(CFLAGS) -c src/my_lib.c -o src/my_lib.o

dist:
	tar -cvf archive.tar my_app

clean:
	rm -f src/main.o src/my_lib.o my_app