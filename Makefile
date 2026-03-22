CC = clang
SRC = ./source/main.c
TARGET = helloSDL

# Homebrew SDL2 paths
INCLUDE = /opt/homebrew/include
LIBDIR  = /opt/homebrew/lib

CFLAGS  = -g -I$(INCLUDE)
LDFLAGS = -L$(LIBDIR) -lSDL2main -lSDL2 -lSDL2_image -lm

all: $(TARGET)

$(TARGET): main.o
	$(CC) -o $(TARGET) main.o $(LDFLAGS)

main.o: $(SRC)
	$(CC) $(CFLAGS) -c $(SRC)

clean:
	rm -f $(TARGET) *.o