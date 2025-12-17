#!/bin/bash

echo "Nivel de poblado: $NIVEL_POBLADO"

sleep 10

if [ "$NIVEL_POBLADO" = "leve" ]; then
    python scripts/populate_small.py
elif [ "$NIVEL_POBLADO" = "moderado" ]; then
    python scripts/populate_medium.py
elif [ "$NIVEL_POBLADO" = "masivo" ]; then
    python scripts/populate_large.py
else
    echo "Nivel no válido"
fi
