. "$LAB_SRC/../../bin/gitsetup.sh"
rm -rf calc bad-commit.txt && mkdir calc && cd calc && git init -q -b main
printf '#!/usr/bin/env bash\n# Exits 0 when calc.sh adds correctly.\n[ "$(./calc.sh add 2 3)" = 5 ] && [ "$(./calc.sh add 10 -4)" = 6 ]\n' > test.sh
printf '#!/usr/bin/env bash\ncase "$1" in\n  add) echo $(( $2 + $3 )) ;;\n  sub) echo $(( $2 - $3 )) ;;\nesac\n' > calc.sh
chmod +x test.sh calc.sh; echo "version 1" > VERSION; gs add . && gs commit -qm "Calculator v1"
bad=$(( RANDOM % 25 + 8 ))
for i in $(seq 2 40); do
  echo "version $i" > VERSION
  echo "- change $i" >> CHANGES.md
  if [ "$i" = "$bad" ]; then sed -i 's/echo $(( $2 + $3 ))/echo $(( $2 + $3 + ($2 > 5) ))/' calc.sh; fi
  gs add . && gs commit -qm "Release step $i"
done
