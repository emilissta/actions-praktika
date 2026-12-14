#!/usr/bin/env bash


if [[ "$#" -ne 3 ]]; then
	echo "naudojimas: $0 <aplankalas> <failas1> <failas2> "
	exit 1
fi


if [[ -d "$1" && -f "$1/$2" &&  -f "$1/nustatymai.txt" ]]; then
	echo "projektas paruostas"
	exit 0
else
	echo "truksta projekto aplanko arba failo"
	exit 1
fi
