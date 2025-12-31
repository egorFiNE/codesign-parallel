CC = clang
CFLAGS = -Wall -Wextra -O2
TARGET = codesign_parallel

$(TARGET): codesign_parallel.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(TARGET)

install: $(TARGET)
	cp $(TARGET) /usr/local/bin/

.PHONY: clean install
