#!/bin/bash

touch lotonumbrid.txt
echo `date` >> lotonumbrid.txt
i=1
while [ $i -le 5 ]; do
	arv=$(( ( RANDOM % 50 ) +1 )) # gen number
	while tail -n 5 lotonumbrid.txt | grep -x -q "$arv"; do # kas selline number juba oli?
		arv=$(( ( RANDOM % 50 ) +1 )) # kui jah siis tee uus
	done
	echo "$arv" >> lotonumbrid.txt # kirjuta maha ja tee järgmine
	((i++))
done

read -n1 -p "[P]rindi ja kustuta või [S]alvesta lotonumbrid.txt? [P/S]: " sisend

case $sisend in
	p|P)
		echo ""
		tail -n6 lotonumbrid.txt
		head -n -6 lotonumbrid.txt > temp && mv temp lotonumbrid.txt ;; # del viimased 6 rida
	s|S)
		echo ""
		echo "salvestatud" ;;
	*)
		echo ""
		echo "viga, salvestatud vaikimisi" ;;
esac
