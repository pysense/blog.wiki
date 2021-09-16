#!/bin/bash

# 更新 Index.md
: > Index.md
for i in $(find -type f -name "[a-z]*.md" | sed -r 's#.*/(.*)\.md$#\1#'); do
    echo - [[$i]] >> Index.md
done

# 更新 Recent.md
> Recent.md
# $() 前后加引号可防止文件名中包含空格时被断开
for i in "$(find ! -path "./.*" ! -path "./vx*json" \
    -type f -name "*.md" ! -name "Index.md" ! -name "Recent.md" ! -name "_*.md" \
    -mtime -7 | sed -r 's#.*/(.*)\.md$#\1#')"; do
    echo "- [[$i]]" >> Recent.md
done

git add -A && git commit -m "$(date +"%Y/%m/%d") Update" && git push
