#!/usr/bin/env bash


if [[ -f "$1" ]]; then
	echo "failas yra"
	exit 0
else
	echo "failo nera"
	exit 1
fi
