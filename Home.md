I use the wiki git repo to store notes and management scripts.

## Tips

**nixpkgs-review with build args**

```
$ nixpkgs-review pr 337542 --print-result --build-args "--max-jobs 0 --builders @${HOME}/.config/nix/machines"
```

