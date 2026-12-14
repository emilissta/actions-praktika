#!/usr/bin/env bash

S=./projekto-patikra.sh


PASS=0
FAIL=0

# Testuojam ar randa failus per projekto-tikrinimas skripta

OUT=$("$S" "projektas" "README.md" "config.txt" 2>/dev/null)
KODAS=$?


if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ Abu failai projekte yra"
  PASS=$((PASS + 1))
else
  echo "❌ Projekto patikra nepavyko: kodas $KODAS"
  FAIL=$((FAIL + 1))
  exit 1
fi


# Testuojam ar tikrina kai aplankalo nėra

OUT=$("$S" "labas" "README.md" "config.txt" 2>/dev/null)
KODAS=$?

if [[ "$KODAS" -eq 1 ]]; then
  echo "✅ Neegistuojančio projekto patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "❌ Neegzistuojančio projekto patikra nepavyko: kodas $KODAS"
  FAIL=$((FAIL + 1))
  exit 1
fi


echo "pavyko atlikti: $PASS is $((PASS + FAIL))"


if [[ "$FAIL" -gt 0 ]]; then
    exit 1
fi
exit 0
