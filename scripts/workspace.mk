include config.local.mk
ifndef WORK_BRANCH
$(error WORK_BRANCH is not set)
endif
ifndef UPSTREAM_BRANCH
$(error WORK_BRANCH is not set)
endif
ifndef LOCAL_CLONE_PATH
$(error LOCAL_CLONE_PATH is not set)
endif
LOCAL_CLONE_DEPTH ?= 5

sync-remote:
	git fetch origin -pP # --prune --prune-tags
	git fetch upstream -pP
	cd master && git rebase upstream/master
	cd $(UPSTREAM_BRANCH) && git rebase upstream/$(UPSTREAM_BRANCH)
	git branch | grep '^ ' | xargs -r git branch -D

sync-local-clone:
	set -ex; for i in $(UPSTREAM_CLONE_PATH) $(LOCAL_CLONE_PATH); do \
		cd "$$i" && git pull --force --depth $(LOCAL_CLONE_DEPTH) --rebase origin && \
		{ git branch; du -sh .; git log -1; } \
	done

# rebase interactively
rbi:
	cd $(UPSTREAM_BRANCH); git merge upstream/$(UPSTREAM_BRANCH)
	cd $(WORK_BRANCH); git rebase -i upstream/$(UPSTREAM_BRANCH)

gc:
	du -sh .bare; git remote prune origin; git remote prune upstream; git gc; du -sh .bare
	cd $(UPSTREAM_CLONE_PATH); du -sh .; git gc; du -sh .
	cd $(LOCAL_CLONE_PATH); du -sh .; git gc; du -sh .

init-workspace:
	[ -d ".bare" ] || { \
		git clone --origin upstream --bare https://github.com/NixOS/nixpkgs.git .bare; \
		echo "gitdir: ./.bare" > .git; \
	}
	[ -d master ] || git worktree add master
	[ -d $(UPSTREAM_BRANCH) ] || git worktree add $(UPSTREAM_BRANCH)
	[ -d $(WORK_BRANCH) ] || git worktree add -B $(WORK_BRANCH) $(WORK_BRANCH) $(UPSTREAM_BRANCH)

init-local-clone:
	[ -d "$(LOCAL_CLONE_PATH)" ] || \
		git clone --depth "$(LOCAL_CLONE_DEPTH)" \
			"file://$(PWD)/$(WORK_BRANCH)" "$(LOCAL_CLONE_PATH)"
	[ -d "$(UPSTREAM_CLONE_PATH)" ] || \
		git clone --depth "$(LOCAL_CLONE_DEPTH)" \
			"file://$(PWD)/$(UPSTREAM_BRANCH)" --branch "$(UPSTREAM_BRANCH)" "$(UPSTREAM_CLONE_PATH)"

.PHONY: sync-* rbi gc init-*

live-installer:
	cd $(WORK_BRANCH) && nix-build '<nixpkgs/nixos>' \
		-A config.system.build.isoImage \
		-I nixos-config=pkgs/desktops/gnome/installer.nix
