#!/bin/bash

: > Index.md
for i in $(find -type f -name "[a-z]*.md" | sed -r 's#.*/(.*)\.md$#\1#'); do
    echo - [[$i]] >> Index.md
done

git add -A && git commit -m "$(date +"%Y/%m/%d") Update" && git push
