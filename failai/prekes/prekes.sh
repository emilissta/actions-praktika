#!/usr/bin/env bash


if [ "$#" == 0 ]; then
	echo "Naudojimas: pateik bent vieną prekę" >&2
 	exit 2

fi


kiekis=0
for preke in "$@"; do
  echo "produktas: $preke"
  kiekis=$(($kiekis + 1))
done
echo "Prekiu kiekis: $kiekis"

