# Run make once per turn, carrying the answer and attempt count forward.
answer ?= $(shell awk 'BEGIN{srand(); print int(rand()*101)}')
attempt ?= 1
.PHONY: play
play:
	@printf "Guess 0 to 100: "; read n || exit 0; \
	case "$$n" in ''|*[!0-9]*) exit 1;; esac; \
	$(MAKE) -s --no-print-directory -f Game.mk turn answer=$(answer) attempt=$(attempt) guess=$$n

.PHONY: turn
turn:
ifeq ($(guess),$(answer))
	@echo "Correct! Guesses taken: $(attempt)"
else
	@echo "$(if $(shell test $(guess) -lt $(answer) 2>/dev/null && echo yes),Too low!,Too high!)"
	@$(MAKE) -s --no-print-directory -f Game.mk answer=$(answer) attempt=$(shell expr $(attempt) + 1)
endif
