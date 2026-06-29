# Makefile moment

PROJECT_NAME := $(notdir $(patsubst %/,%,$(CURDIR)))
OUTPUT := $(PROJECT_NAME)

# 1. Intercept the arguments after the first command
ifeq ($(firstword $(MAKECMDGOALS)),run)
  RUN_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  # 2. Turn those arguments into "do-nothing" targets so make doesn't complain
  $(eval $(RUN_ARGS):;@:)
endif

.SILENT:

build: clear
	mkdir -p build/
	odin build . -out:build/$(OUTPUT) -debug

run: build
	./build/$(OUTPUT) $(RUN_ARGS)

build-release: clear
	mkdir -p build/
	odin build ./ -out:build/$(OUTPUT) -o:speed

clear:
	rm -rf build

