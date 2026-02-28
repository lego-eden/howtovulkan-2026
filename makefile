CC=g++
CFLAGS=-g -std=c++20 -O1 -Wall -Wpedantic
LDLIBS=-lSDL3 -ltinyobjloader -lktx -lslang

SOURCES=$(wildcard src/*.cpp)
OBJECTS=$(patsubst src/%.cpp, out/%.o, $(SOURCES))

out/main: $(OBJECTS) | out/
	$(CC) $^ -o out/main $(LDLIBS)

out/%.o: src/%.cpp | out/
	$(CC) $(CFLAGS) -c $^ -o $@

out/:
	mkdir out/

.PHONY: clean run
clean:
	rm -f $(OBJECTS) out/main

run: out/main
	./out/main
