#!/usr/bin/env bash


S=./vaisiai.sh

PASS=0
FAIL=0


echo "Testas: $S"

# su dviem argumentais

OUT=$("$S" Obuolys Burokas 2>/dev/null)
KODAS=$?

if [[ "$OUT" == $'pasirinktas vaisius: Obuolys\npasirinktas vaisius: Burokas' ]] && [[ $KODAS == 0 ]]; then
        echo "✅ Isvestis sutapo, kodas: $KODAS"
        PASS=$((PASS + 1))
else
	echo "❌ isvestis nesutapo"
        echo "gauta: (kodas: $KODAS): $OUT"
        FAIL=$((FAIL + 1))
	exit 1
fi

OUT=$("$S" Obuolys 2>/dev/null)
KODAS=$?

if [[ "$OUT" == "pasirinktas vaisius: Obuolys" ]] && [[ "$KODAS" == 0 ]]; then
  echo "✅ Nauja patikra pavyko, kodas: $KODAS"
  PASS=$((PASS + 1))
else
  echo "❌ Nauja patikra nepavyko"
  echo "gauta: (kodas: $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi



echo "islaikyta"
echo "$PASS / $((PASS + FAIL))"

if [[ "$FAIL" > 0 ]]; then
        echo 1
        exit 1
fi
