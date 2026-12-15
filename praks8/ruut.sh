#!/bin/bash

# argument check #
if [ "$#" -ne 3 ]; then
	echo "Palun anna 3 sisendit"
	exit
elif [ $1 -eq 0 ]; then
	echo "A ei saa olla null"
	exit
fi

# diskriminant #
d=$(( ($2 ** 2) - ((4 * $1) *$3) ))
echo "Diskriminant on $d"
if [ $d -le 0 ]; then
	echo "Lahendid puuduvad"
	exit
fi

juur=$(echo "sqrt($d)" | bc -l)
#echo "juur $juur"
b=$(( 2 * $1 ))
#echo "b $b"
a1=$(echo "( ( -1 * $2 ) - $juur )" | bc -l)
a2=$(echo "( $2 - $juur )" | bc -l)
#echo "a1 $a1 a2 $a2"
x1=$(echo "( $a1 / $b )" | bc -l)
x1=$(printf "%.5f" $x1)
x2=$(echo "( $a2 / $b )" | bc -l)
x2=$(printf "%.5f" $x2)


re='^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$'
if [[ $x1 =~ $re ]]; then
	:
else
	echo "Esimene lahend pole reaalarv"
	x1="fake"
fi
if [[ $x2 =~ $re ]]; then
	:
else
	echo "Teine lahend pole reaalarv"
	x2="fake"
fi
if [[ $x1 == $x2 ]]; then
	echo "Lahend on $x1"
else
	echo "Llahendid on $x1 ja $x2"
fi
