CC ?= gcc
AR ?= ar
CFLAGS ?= -std=c23 -O2 -Wall -Wextra -Wpedantic

LIB = libplaincds.a

SOURCES = \
    single-linked-list.c \
    double-linked-list.c \
    stack.c \
    queue.c \
    deque.c \
    dynamic-array.c \
    priority-queue.c \
    hash-map.c \
    binary-search-tree.c

TEST_BIN = tests/test-containers$(if $(filter Windows_NT,$(OS)),.exe)

OBJECTS = $(SOURCES:.c=.o)

.PHONY: all test clean

all: $(LIB)

$(LIB): $(OBJECTS)
	$(AR) rcs $@ $^

%.o: %.c $(wildcard *.h)
	$(CC) $(CFLAGS) -c $< -o $@

test: $(TEST_BIN)
	./$(TEST_BIN)

$(TEST_BIN): tests/test.c $(LIB)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIB) $(LDLIBS)

clean:
	rm -f $(OBJECTS) $(LIB) $(TEST_BIN)
