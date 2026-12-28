. "$LAB_SRC/../../bin/gitsetup.sh"
rm -rf shop && mkdir shop && cd shop && git init -q -b main
echo "# Shop" > README.md && gs add . && gs commit -qm "Initial commit"
echo "home page" > home.txt && gs add . && gs commit -qm "Add home page"
