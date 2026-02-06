
CC = gcc
CFLAGS = -Wall -Wextra -std=c99

TARGET = grade_system

OBJS = functions.o driver.o


# Default target: build the executable

all: $(TARGET)


$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)
	@echo "Build successful! Executable: $(TARGET)"


functions.o: functions.c grade_system.h
	$(CC) $(CFLAGS) -c functions.c -o functions.o


driver.o: driver.c grade_system.h
	$(CC) $(CFLAGS) -c driver.c -o driver.o


clean:
	rm -f $(OBJS) $(TARGET)
	@echo "Cleaned all files and executable"


run: all
	./$(TARGET)


test: all
	@echo "==================== Running Tests ===================="
	./$(TARGET)
	@echo "======================================================="

.PHONY: all clean run test help