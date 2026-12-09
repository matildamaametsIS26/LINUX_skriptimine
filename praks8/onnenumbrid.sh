#!/bin/bash
# leiab kõik õnnenumbrid vahemikus 1000-9999

for arv in {1000..9999}; do

arv2=$arv
check=1
while [ $check -eq 1 ]; do
while [ $arv -ne 0 ]; do
	#echo "arv $arv"
	jaak=$(($arv % 10))
	#echo "arv $arv jaak $jaak"
	summa=$(($summa + $jaak))
	#echo "summa $summa jaak $jaak"
	arv=$(($arv / 10))
	#echo "arv $arv"
done
if [ $summa -lt 10 ]; then
	check=0
	continue
fi
arv=$summa
summa=0
jaak=0
done
#echo "$summa"

if [ $summa -eq 7 ]; then
echo "õnnenumber: $arv2"
fi
summa=0
jaak=0

done
