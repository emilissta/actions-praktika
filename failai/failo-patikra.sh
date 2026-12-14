#!/usr/bin/env bash


if [[ -f "$1" ]]; then
	echo "failas yra"
	exit 1
else
	echo "failo nera"
	exit 0
fi
