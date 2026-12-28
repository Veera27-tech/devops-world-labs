. "$LAB_SRC/../../bin/gitsetup.sh"
rm -rf api && mkdir api && cd api && git init -q -b main
printf 'def handler():\n    return "ok"\n' > app.py && printf '__pycache__/\n' > .gitignore && gs add . && gs commit -qm "Initial commit"
printf 'def handler():\n    return "ok"\n\ndef health():\n    return "up"\n' > app.py && gs commit -qam "Add health check"
printf 'import logging\nlogging.basicConfig(level="DEBUG", filename="debug.log")\n' | cat - app.py > app.tmp && mv app.tmp app.py && echo "verbose" > debug.log && gs add . && gs commit -qm "Add debug logging"
printf '\ndef version():\n    return "1.2"\n' >> app.py && gs commit -qam "Add version endpoint"
printf 'DB_PASSWORD=practice-only-not-real\n' > secrets.txt && git add secrets.txt
