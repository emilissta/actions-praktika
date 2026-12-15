#!/usr/bin/env bash


if [[ "$1" == "200" ]]; then
	echo "paslauga veikia"
	exit 0
else
	echo "paslauga neveikia"
	exit 11

fi
