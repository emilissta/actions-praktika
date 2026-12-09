#!/usr/bin/env bash

# parodyti pakeitimus
git status

# irasyti commit zinute
read -r -p "irasykite commit zinute: " commit_message


# prideda atnaujinimus ir siuncia pakeitimus 
git add . && git commit -m "commit_message" && git push
