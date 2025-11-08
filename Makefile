CFLAGS=-Iinclude

all: libnoise1234.a

clean:
	rm -f libnoise1234.a
	rm -f noise1234.o

libnoise1234.a: noise1234.o
	ar rcs libnoise1234.a noise1234.o

%.o: %.c include/noise1234.h
	$(CC) $(CFLAGS) $< -c -o $@

.PHONY: all clean

