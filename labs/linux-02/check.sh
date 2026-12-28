L=/var/log/shop/access.log
t "errors.txt has every 5xx line, in order" "Filter on field 4 with awk." 'diff -q <(awk "\$4>=500 && \$4<600" '$L') errors.txt'
t "count.txt has the number of 5xx lines" "Count the lines in errors.txt." '[ "$(tr -d " \n" < count.txt)" = "$(awk "\$4>=500 && \$4<600" '$L' | wc -l)" ]'
t "top-ip.txt has the busiest IP" "Count requests per IP with sort | uniq -c." '[ "$(tr -d " \n" < top-ip.txt)" = "$(awk "{print \$1}" '$L' | sort | uniq -c | sort -rn | awk "NR==1{print \$2}")" ]'
t "slow.txt lists slow paths, unique and sorted" "Field 5 is the time in ms." 'diff -q <(awk "\$5>1000{print \$3}" '$L' | sort -u) slow.txt'
