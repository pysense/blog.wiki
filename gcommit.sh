#!/bin/bash

# 更新 Index.md
: > Index.md
#for i in $(find -type f -name "[a-z]*.md" | sed -r 's#.*/(.*)\.md$#\1#'); do
#    echo - [[$i]] >> Index.md
#done
find -type f -name "[a-z]*.md" | sed -r 's#.*/(.*)\.md$#\1#' |
    xargs -I {} echo "- [[{}]]" >> Index.md

# 更新 Recent.md
> Recent.md
echo -e "最近7天内修改：\n" >> Recent.md
find ! -path "./.*" ! -path "./vx*json" \
    -type f -name "*.md" \
    ! -name "Index.md" ! -name "Recent.md" ! -name "_*.md" \
    -mtime -7 | sed -r 's#.*/(.*)\.md$#\1#' \
    | xargs -I {} echo "- [[{}]]" >> Recent.md

git add -A && git commit -m "$(date +"%Y/%m/%d") Update" && git push
