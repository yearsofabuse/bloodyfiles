#!/bin/sh
# Rewrites the `symbols` list in package.blood from the extern services, so it can't drift.
syms=$(cat win.blood draw.blood shellops.blood app.blood main.blood 2>/dev/null | grep -oE '= "[A-Za-z_0-9]+"' | sed 's/= "//;s/"//' | sort -u)
{
  sed '/symbols: \[/q' package.blood
  echo '            "@indirect", "bf_*",'
  echo "$syms" | sed 's/.*/            "&",/'
  sed -n '/symbols: \[/,$p' package.blood | sed -n '/^        \]/,$p'
} > package.new && mv package.new package.blood
