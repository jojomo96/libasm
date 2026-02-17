NAME = libasm.a
NASM = nasm
NASMFLAGS = -f elf64
CC = cc
CFLAGS = -Wall -Wextra -Werror
AR = ar rcs
RM = rm -rf

TEST_NAME = test/main
TEST_SRC  = test/main.c

OBJ_DIR = obj

MANDATORY_SRCS = \
	src/mandatory/ft_strlen.s \
	src/mandatory/ft_strcpy.s \
	src/mandatory/ft_strcmp.s \
	src/mandatory/ft_write.s \
	src/mandatory/ft_read.s \
	src/mandatory/ft_strdup.s

BONUS_SRCS = \
	src/bonus/ft_atoi_base_bonus.s \
	src/bonus/ft_list_push_front_bonus.s \
	src/bonus/ft_list_size_bonus.s \
	src/bonus/ft_list_sort_bonus.s \
	src/bonus/ft_list_remove_if_bonus.s

MANDATORY_OBJS = $(MANDATORY_SRCS:%.s=$(OBJ_DIR)/%.o)
BONUS_OBJS = $(BONUS_SRCS:%.s=$(OBJ_DIR)/%.o)

all: $(NAME)

$(NAME): $(MANDATORY_OBJS)
	$(AR) $(NAME) $(MANDATORY_OBJS)

bonus: $(MANDATORY_OBJS) $(BONUS_OBJS)
	$(AR) $(NAME) $(MANDATORY_OBJS) $(BONUS_OBJS)

$(OBJ_DIR)/%.o: %.s
	mkdir -p $(dir $@)
	$(NASM) $(NASMFLAGS) $< -o $@

$(TEST_NAME): $(TEST_SRC) $(NAME)
	$(CC) $(CFLAGS) $(TEST_SRC) -Iinclude -L. -lasm -o $(TEST_NAME)

test: $(TEST_NAME)

clean:
	$(RM) $(OBJ_DIR)

fclean: clean
	$(RM) $(NAME) $(TEST_NAME)

re: fclean all

.PHONY: all clean fclean re bonus test
