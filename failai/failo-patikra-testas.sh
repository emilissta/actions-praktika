#!/usr/bin/env bash

S=./failai/failo-patikra.sh

PASS=0
FAIL=0

if [[ -e "tokio-failo-nera.txt" ]]; then
    echo "Pasirink kitą neegzistuojančio failo vardą"
    exit 1
fi



OUT=$("$S" "README.md" 2>/dev/null)
KODAS=$?

if [[ "$OUT" == $'failas yra' ]] && [[ $KODAS == 0 ]]; then
	echo "✅ Isvestis sutapo, kodas: $KODAS"
	PASS=$((PASS + 1))
else
	echo "❌ isvestis nesutapo, kodas: $KODAS"
	FAIL=$((FAIL + 1))
fi



OUT=$("$S" tokio-failo-nera.txt 2>/dev/null)
KODAS=$?

if [[ "$OUT" == $'failo nera' ]] && [[ $KODAS == 1 ]]; then
        echo "✅ Isvestis sutapo, kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ isvestis nesutapo, kodas: $KODAS"
        FAIL=$((FAIL + 1))
fi




if [[ "$FAIL" -gt 0 ]]; then
    exit 1
fi
exit 0



