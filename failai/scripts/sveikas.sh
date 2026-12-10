#!/usr/bin/env bash


if [ "$#" -lt 1 ]; then
  echo "Naudojimas: $0 <vardai>." >&2
  exit 2
fi


kiekis=0
for vardas in "$@"; do
  echo "Sveiki, $vardas"
  kiekis=$(($kiekis + 1))
done
echo "Pasveikinta: $kiekis"
