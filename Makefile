# change this to the name of your compiler executable
COMPILER = ./compiler

all:
	@echo "Build your compiler here"

test: all
	$(COMPILER) test.pas
	./test
	echo $$?

