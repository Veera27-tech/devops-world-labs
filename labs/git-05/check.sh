cd calc 2>/dev/null || { no "Folder calc exists" "lab reset"; return 0; }
# work out the answer: the first commit on main whose calc.sh fails the test
ANS=""; for c in $(git rev-list --reverse main); do
  s=$(git show "$c:calc.sh"); r1=$(bash -c "$s" _ add 2 3); r2=$(bash -c "$s" _ add 10 -4)
  if [ "$r1" != 5 ] || [ "$r2" != 6 ]; then ANS=$c; break; fi
done
export ANS
t "bad-commit.txt has the first bad commit" "git bisect run ./test.sh tells you." '[ -n "$ANS" ] && [ "$(tr -d " \n" < ../bad-commit.txt)" = "$ANS" ]'
t "The bisect is finished" "git bisect reset" '[ ! -f .git/BISECT_LOG ]'
t "You are back on main" "git bisect reset, or git switch main" '[ "$(git branch --show-current)" = main ]'
