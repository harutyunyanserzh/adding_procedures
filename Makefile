COMPILER = ./CR

all:
	echo "Using existing CR compiler"

test:
	$(COMPILER) test.atg /C
