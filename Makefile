
IMAGE = claude
NAME = claude-code

MAKEFILE_P = $(realpath $(lastword $(MAKEFILE_LIST)))
MAKEFILE_D = $(dir $(MAKEFILE_P))
DOT_CLAUDE = $(MAKEFILE_D)/dot-claude

.PHONY: connect attach run image

connect: COMMAND = /bin/bash
connect: FLAGS = --memory 4gb
connect: ARGS =
connect:
	container run --rm -it --name $(NAME) $(FLAGS) \
	 -e CLAUDE_CODE_NO_FLICKER=0 \
	 -e CLAUDE_CONFIG_DIR=/root/.claude \
	 -v $(DOT_CLAUDE):/root/.claude \
	 -v $(PWD):/workspace/$(PWD) \
	 -w /workspace/$(PWD) \
	 $(IMAGE) $(COMMAND) $(ARGS)

attach: COMMAND = /bin/bash
attach: ARGS =
attach:
	container exec -it $(NAME) $(COMMAND) $(ARGS)

run: COMMAND = claude
run: FLAGS =
run: ARGS =
run:
	make -f $(MAKEFILE_P) connect COMMAND=$(COMMAND) FLAGS=$(FLAGS) ARGS=$(ARGS)

image: ARGS =
image:
	container build -t $(IMAGE) $(ARGS) .devcontainer
