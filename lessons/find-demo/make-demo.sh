#!/bin/bash
# Builds site/, a messy project folder for the find lesson. Safe to re-run: it starts from scratch.
# The big files are sparse (truncate), so they take almost no real disk space.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf site && mkdir -p site/{logs,backup,photos,tmp/empty,notes,scripts}
cd site
echo '<h1>Home</h1>'  > index.html
echo '<h1>About</h1>' > about.html
: > empty.txt
printf 'INFO started\n' > logs/app.log
printf 'GET / 200\n'    > logs/access.log
printf 'INFO old run\n' > logs/old-2024.log
cp index.html backup/index.html.bak
cp about.html backup/about.html.bak
echo 'draft' > backup/notes.txt.bak
truncate -s 3M   photos/Beach.JPG
truncate -s 200K photos/cat.jpg
truncate -s 150M photos/video.mp4
echo 'cache'   > tmp/cache.tmp
echo 'session' > tmp/session.tmp
printf '# Todo\nTODO: fix the login page\n' > notes/todo.md
printf '# Ideas\nA dark mode.\n'              > notes/ideas.md
printf '# Plan\nTODO: write tests\n'          > notes/plan.md
printf '#!/bin/bash\necho deploying\n' > scripts/deploy.sh && chmod 755 scripts/deploy.sh
ln -s logs/app.log latest.log
touch -d '60 days ago' logs/old-2024.log backup/*.bak
touch -d '40 days ago' notes/ideas.md
echo "site/ ready: $(find . -type f | wc -l) files"
