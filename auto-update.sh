#!/data/data/com.termux/files/usr/bin/bash

cd ~/my-second-site || exit 1

echo "AUTO UPDATE SYSTEM STARTED"

inotifywait -m -r -q \
-e close_write,create,delete,moved_to,moved_from \
--exclude '(^|/)\.git(/|$)' . |
while IFS= read -r event
do
    sleep 2

    git add -A

    if git diff --cached --quiet; then
        continue
    fi

    git commit -m "Auto update website"

    git push origin main || echo "Push failed. Check GitHub login."
done
