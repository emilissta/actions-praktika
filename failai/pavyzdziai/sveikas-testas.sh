#!/usr/bin/env bash


S=./failai/scripts/sveikas.sh

PASS=0
FAIL=0


echo "Testas: $S"

# su vienu argumentu
OUT=$("$S" Ona 2>/dev/null)
KODAS=$?

if [[ "$OUT" == $'Sveiki, Ona\nPasveikinta: 1' ]] && [[ $KODAS == 0 ]]; then
	echo "✅ Isvestis sutapo"
	PASS=$((PASS + 1))
else
	echo "❌ isvestis nesutapo"
	echo "gauta: (kodas: $KODAS): $OUT"
	FAIL=$((FAIL + 1))
fi



#be argumento tikrinimas

OUT=$("$S" 2>/dev/null)
KODAS=$?

if [[ -z "$OUT" ]] && [[ "$KODAS" == 2 ]]; then
        echo "✅  be argumento: stdout tuscias, kodas 2"
        PASS=$((PASS + 1))
else
        echo "❌  be argumento: tiketasi tuscio stdout ir kodo 2"
        echo "gauta: (kodas: $KODAS): $OUT"
        FAIL=$((FAIL + 1))
fi



# instrukcija neturi patekti i stdout

if ! printf '%s/n' "$OUT" | grep -qi "naudojimas"; then
	echo "✅ instrukcija nepateko i stdout"
	PASS=$((PASS + 1))
else
	echo "❌ instrukcija pateko i stdout"
	echo "gauta: $OUT"
	FAIL=$((FAIL + 1))
fi



 echo "islailyta $PASS / $((PASS + FAIL))"

if [[ "$FAIL" > 0 ]]; then
         exit 1
fi
