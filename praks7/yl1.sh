#!/bin/bash
# see skript väljastab ruudulise kujundi tärnidest

for (( i = 1; i <= 5; i++ )); do
	echo -n "$i. "
	for (( j = 1; j <= 5; j++ )); do
		echo -n "* "
	done
echo ""
done
