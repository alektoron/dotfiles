dotfiles:
	@bash ./install.sh

force:
	./install.sh --force

test:
	./install.sh --test

dry-dotfiles:
	./install.sh --dry-run