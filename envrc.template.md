**Insync**

```
export NIXPKGS_ALLOW_UNFREE=1
export b="nix build .#insync --impure"
export e="gvem pkgs/by-name/in/insync/package.nix"
```
**echidna**

```
#export NIXPKGS_ALLOW_BROKEN=1
export bb="nix build --max-jobs 0 --builders @$HOME/.config/nix/machines --impure"
export b="$bb .#echidna"
export e="gvem $PWD/pkgs/tools/security/echidna/default.nix"
```

**hevm**

```
export NIXPKGS_ALLOW_BROKEN=1
#export bb="nix build --max-jobs 0 --builders @$HOME/.config/nix/machines --impure"
export bb="nix build --impure"
export b="$bb .#haskellPackages.hevm"
export e="gvem $PWD/pkgs/tools/security/echidna/default.nix"
```

**nixpkgs-review with build args**

```
$ nixpkgs-review pr 337542 --print-result --build-args "--max-jobs 0 --builders @${HOME}/.config/nix/machines"
```
