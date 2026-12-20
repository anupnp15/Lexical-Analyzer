VPATH = source_code

SRCS = main.c lexer.c
OBJ = $(SRCS:.c=.o)

lexer.exe: $(OBJ)
	gcc -o $@ $^

%.o: %.c
	gcc -c "$<" -o "$@"

.PHONY: clean

clean:
	rm -f *.o *.exe