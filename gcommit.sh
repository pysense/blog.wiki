#!/bin/bash

: > index.md
for i in $(find -name "[^_]*.md" | sed -r 's/\.\/(.*)\.md$/\1/'); do
    if [[ $i == 'Home' ]]; then continue; fi
    if [[ $i == 'index' ]]; then continue; fi
    echo - [[$i]] >> index.md
done

git add -A && git commit -m "$(date +"%Y/%M/%d") Update" && git push
