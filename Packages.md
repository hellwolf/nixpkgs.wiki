
# Insync

## Code Snippets

```nix
      icons_dir=usr/share/icons/hicolor
      for i in 16 32 48 64 96 128 256 512; do
          j="$i"x"$i"
          mkdir -p $icons_dir/$j/status
          for c in alert normal offline paused synced syncing; do
              convert -background none -size $j \
                  $icons_dir/scalable/status/insync-$c.svg $icons_dir/$j/status/insync-$c.png
          done
      done
```

```nix
      p1=usr/lib/insync/PySide2/plugins
      p2=${libsForQt5.qt5.qtsvg.bin}/lib/qt-5.*/plugins
      rm -f $p1/iconengines/libqsvgicon.so
      cp -sv $p2/iconengines/libqsvgicon.so $p1/iconengines/libqsvgicon.so
      rm -f $p1/imageformats/libqsvg.so
      cp -sv $p2/imageformats/libqsvg.so $p1/imageformats/libqsvg.so
```
