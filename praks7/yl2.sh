#!/bin/bash
# sama mis eelmine, aga kasutaja sisetsab ridade ja sümbolite arvu

read -p "Sisesta ridade arv: " rida
read -p "Sisesta tarnide arv reas: " arv

for (( i = 1; i <= $rida; i++ )); do
	echo -n "$i. "
	for (( j = 1; j <= $arv; j++ )); do
		echo -n "* "
	done
echo ""
done
