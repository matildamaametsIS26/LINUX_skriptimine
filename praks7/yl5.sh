#!/bin/bash
# poolitab ruudu diagonaalis

read -p "Sisesta ridade arv: " rida

for (( i = 1; i <= $rida; i++ )) do ### ridade arv
	echo -n "$i. "
	for (( j = $rida; j > $i; )); do
		echo -n "o "
		j=$(( $j - 1 ))
	done
	for (( k = 1; k <= $i; k++ )); do
		echo -n "* "
	done
echo ""
done

