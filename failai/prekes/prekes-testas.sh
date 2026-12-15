#!/usr/bin/env bash


S=./prekes.sh

PASS=0
FAIL=0


echo "Testas: $S"

# su dviem argumentais
OUT=$("$S" Knyga Puodelis 2>/dev/null)
KODAS=$?

if [[ "$OUT" == $'Preke: Knyga\nPreke: Puodelis\nPrekiu kiekis: 2' ]] && [[ $KODAS == 0 ]]; then
        echo "✅ Isvestis sutapo, kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ isvestis nesutapo"
        echo "gauta: (kodas: $KODAS): $OUT"
        FAIL=$((FAIL + 1))
	exit 1
fi


# be argumentu
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [[ -z "$OUT" ]] && [[ $KODAS == 2 ]]; then
        echo "✅ be argumentu stdout tuscias, kodas $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ stdout nera tuscias"
        echo "gauta: (kodas: $KODAS): $OUT"
        FAIL=$((FAIL + 1))
	exit 1
fi

#tikrina ar yra instrukacija
OUT=$( { "$S" 1>/dev/null; } 2>&1 )
KODAS=$?

if printf '%s\n' "$OUT" | grep -q "Naudojimas: pateik bent vieną prekę" && [[ $KODAS == 2 ]]; then
        echo "✅ stderr turi tikslia instrukcija, kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ neturi instrukcijos arba ji netiksli"
        echo "gauta: $OUT"
	FAIL=$((FAIL + 1))
	exit 1
fi


echo "islaikyta"
echo "$PASS / $((PASS + FAIL))"

if [[ "$FAIL" > 0 ]]; then
	echo 1
	exit 1
fi

echo $?
