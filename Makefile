NAME = libasm.a
NASM = nasm
NASMFLAGS = -f elf64
CC = cc
CFLAGS = -Wall -Wextra -Werror
AR = ar rcs
RM = rm -f

MANDATORY_SRCS = \
	src/mandatory/ft_strlen.s \
	src/mandatory/ft_strcpy.s \
	src/mandatory/ft_strcmp.s \
	src/mandatory/ft_write.s \
	src/mandatory/ft_read.s \
	src/mandatory/ft_strdup.s

MANDATORY_OBJS = $(MANDATORY_SRCS:.s=.o)

BONUS_SRCS = \
	src/bonus/ft_atoi_base_bonus.s \
	src/bonus/ft_list_push_front_bonus.s \
	src/bonus/ft_list_size_bonus.s \
	src/bonus/ft_list_sort_bonus.s \
	src/bonus/ft_list_remove_if_bonus.s

BONUS_OBJS = $(BONUS_SRCS:.s=.o)

all: $(NAME)

$(NAME): $(MANDATORY_OBJS)
	$(AR) $(NAME) $(MANDATORY_OBJS)

%.o: %.s
	$(NASM) $(NASMFLAGS) $< -o $@

bonus: $(MANDATORY_OBJS) $(BONUS_OBJS)
	$(AR) $(NAME) $(MANDATORY_OBJS) $(BONUS_OBJS)

clean:
	$(RM) $(MANDATORY_OBJS) $(BONUS_OBJS)

fclean: clean
	$(RM) $(NAME) test/main

re: fclean all

.PHONY: all clean fclean re bonus
