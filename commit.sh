#!/usr/bin/env bash

# parodyti pakeitimus
git status

# patirkinti ar yra pakeitimu

#echo "$(git status --porcelain)"

if [[ -z "$(git status --porcelain)" ]]; then
	echo "nera pakeitimu"
	exit 0
fi

# po git status klausiam ar testi commita
read -r -p "ar testi (taip/ne): " atsakymas

if [[ "$atsakymas" != "taip" ]]; then 
	echo "sustabdyta"
	exit 0
fi

# irasyti commit zinute

commit_message=$1

if [[ -z "$commit_message" ]]; then
	read -r -p "irasykite commit zinute: " commit_message
fi


# prideda atnaujinimus ir siuncia pakeitimus 
git add . && git commit -m "$commit_message" && git push
