
IMAGE = claude
NAME = claude-code

MAKEFILE_P = $(realpath $(lastword $(MAKEFILE_LIST)))
MAKEFILE_D = $(dir $(MAKEFILE_P))
DOT_CLAUDE = $(MAKEFILE_D)/dot-claude

.PHONY: connect attach run image

connect: COMMAND = /bin/bash
connect: FLAGS =
connect: ARGS =
connect:
	container run --rm -it --name $(NAME) $(FLAGS) \
	 -e CLAUDE_API_KEY="$(SECRET)" \
	 -v $(DOT_CLAUDE):/home/node/.claude \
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
