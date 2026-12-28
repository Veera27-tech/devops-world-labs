. "$LAB_SRC/../../bin/gitsetup.sh"
rm -rf service && mkdir service && cd service && git init -q -b main
printf 'name: shop\nport: 80\nreplicas: 1\n' > config.yml && gs add . && gs commit -qm "Add config"
gs switch -qc feature/port
printf 'name: shop\nport: 8080\nreplicas: 3\n' > config.yml && gs commit -qam "Use port 8080 and 3 replicas"
gs switch -q main
printf 'name: shop-web\nport: 81\nreplicas: 2\n' > config.yml && gs commit -qam "Rename service"
