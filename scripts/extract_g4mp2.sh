#!/bin/bash
# Extrai energias G4(MP2) dos .log (0 K, entalpia, energia livre) em Hartree e eV
# Uso: ./extract_g4mp2.sh arquivo1.log [arquivo2.log ...]

HARTREE_TO_EV=27.2114

if [ $# -eq 0 ]; then
    echo "Uso: $0 arquivo1.log [arquivo2.log ...]"
    exit 1
fi

printf "%-35s %15s %15s %15s\n" "Arquivo" "E(0 K)/Ha" "H(298)/Ha" "G(298)/Ha"
printf "%s\n" "$(printf '=%.0s' {1..85})"

for f in "$@"; do
    if [ ! -f "$f" ]; then
        echo "  [!] $f: nao encontrado"
        continue
    fi

    E0=$(grep -E "G4MP2\(0 K\)" "$f" | tail -1 | awk '{print $3}')
    H298=$(grep -E "G4MP2 Enthalpy" "$f" | tail -1 | awk '{print $3}')
    G298=$(grep -E "G4MP2 Free Energy" "$f" | tail -1 | awk '{print $4}')

    printf "%-35s %15s %15s %15s\n" "$(basename "$f")" "${E0:-?}" "${H298:-?}" "${G298:-?}"
done

echo ""
echo "Lembrete: multiplique por $HARTREE_TO_EV para converter Hartree -> eV"
echo "Limiar de dissociacao: DE_th = E(radical) + E(anion) - E(alvo)"
