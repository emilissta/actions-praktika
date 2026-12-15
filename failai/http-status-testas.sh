#!/usr/bin/env bash

PASS=0
FAIL=0

# tikrinam kai statusas teisingas
./http-status.sh 200 >/dev/null 2>&1
KODAS=$?

if [[ $KODAS -eq 0 ]]; then
	echo "200 patikra pavyko"
	PASS=$((PASS + 1))
else
	echo "200 patikra nepavyko"
	FAIL=$((FAIL + 1))
	exit 1

fi


#tikrinam kai statusas klaidinas

./http-status.sh 500 >/dev/null 2>&1
KODAS=$?

if [[ $KODAS -eq 1 ]]; then
        echo "500 patikra pavyko"
        PASS=$((PASS + 1))
else
        echo "500 patikra nepavyko: kodas $KODAS"
        FAIL=$((FAIL + 1))
        exit 1

fi



echo "pavyko: $PASS is $((PASS + FAIL))"
