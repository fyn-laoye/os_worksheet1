# UFCFWK-15-2 Operating Systems - Worksheet 1 Makefile
CC = gcc
CFLAGS = -m32
NASM = nasm
NASMFLAGS = -f elf -i src/

SRC_DIR = src

COMMON_OBJS = $(SRC_DIR)/driver.o $(SRC_DIR)/asm_io.o
TARGETS = $(SRC_DIR)/task1 $(SRC_DIR)/task1_2 $(SRC_DIR)/task2_1 $(SRC_DIR)/task2_2 $(SRC_DIR)/task2_3

all: $(TARGETS)

$(SRC_DIR)/task1: $(SRC_DIR)/task1.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $(COMMON_OBJS) $(SRC_DIR)/task1.o -o $@

$(SRC_DIR)/task1_2: $(SRC_DIR)/task1_2.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $(COMMON_OBJS) $(SRC_DIR)/task1_2.o -o $@

$(SRC_DIR)/task2_1: $(SRC_DIR)/task2_1.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $(COMMON_OBJS) $(SRC_DIR)/task2_1.o -o $@

$(SRC_DIR)/task2_2: $(SRC_DIR)/task2_2.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $(COMMON_OBJS) $(SRC_DIR)/task2_2.o -o $@

$(SRC_DIR)/task2_3: $(SRC_DIR)/task2_3.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $(COMMON_OBJS) $(SRC_DIR)/task2_3.o -o $@

$(SRC_DIR)/%.o: $(SRC_DIR)/%.asm
	$(NASM) $(NASMFLAGS) $< -o $@

$(SRC_DIR)/driver.o: $(SRC_DIR)/driver.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(SRC_DIR)/*.o $(TARGETS)

.PHONY: all clean