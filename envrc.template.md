**Insync**

```
export NIXPKGS_ALLOW_UNFREE=1
export b="nix build .#insync --impure"
```
**echidna**

```
#export NIXPKGS_ALLOW_BROKEN=1
export bb="nix build --max-jobs 0 --builders @$HOME/.config/nix/machines --impure"
export b="$bb .#echidna"
export e="gvem $PWD/pkgs/tools/security/echidna/default.nix"
```
