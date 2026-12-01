#!/bin/bash
# sarnane skript, see teeb seest tühja ruudu

read -p "Sisesta ridade arv: " rida
read -p "Sisesta tarnide arv reas: " arv

for (( i = 1; i <= $rida; i++ )); do
	echo -n "$i. "
	for (( j = 1; j <= $arv; j++ )); do
		if [ $i -eq 1 -o $i -eq $rida ]; then ### kui on esimene või viimane rida
			echo -n "* "
		else
			if [ $j -eq 1 -o $j -eq  $arv ]; then ### kui on esimene või viimane koht
				echo -n "* "
			else
				echo -n "  "
			fi
		fi
	done
echo ""
done
