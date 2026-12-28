cd app && [ -f debug.log ] || head -c 30000000 /dev/zero | tr '\0' 'x' | fold -w 100 > debug.log
mkdir -p .git && echo "not a real repo" > .git/HEAD
