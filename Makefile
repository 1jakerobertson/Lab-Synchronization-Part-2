CC=gcc
CFLAGS=-I. -pthread -std=c99 -g
DEPS = BENSCHILLIBOWL.h
OBJ = BENSCHILLIBOWL.o main.o 

%.o: %.c $(DEPS)
	$(CC) -c -o $@ $< $(CFLAGS)

main: $(OBJ)
	$(CC) -o $@ $^ $(CFLAGS)

clean:
	rm -f *.o main
