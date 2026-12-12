NAME	= libasm.a

AS		= nasm
ASFLAGS = -f elf64
ARFLAGS	= rcs
RM		= rm -rf

SRC_DIR		= src
BUILD_DIR	= build

SRCS	= ft_strlen.s ft_strcpy.s
OBJS	= $(addprefix $(BUILD_DIR)/,$(SRCS:.s=.o))

all: $(BUILD_DIR) $(NAME)

$(BUILD_DIR):
	mkdir -p $@

$(NAME): $(OBJS)
	$(AR) $(ARFLAGS) $@ $^

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.s
	$(AS) $(ASFLAGS) $< -o $@

test: all

clean:
	$(RM) $(BUILD_DIR)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re
