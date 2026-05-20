#!/bin/bash

if [ "$1" == "--date" ]; then
    date
elif [ "$1" == "--logs" ]; then
    if [ -z "$2" ]; then
        LICZBA=100
    else
        LICZBA=$2
    fi
    for i in $(seq 1 $LICZBA); do
        echo "Nazwa pliku: log$i.txt, Skrypt: $0, Data: $(date)" > "log$i.txt"
    done
elif [ "$1" == "--help" ]; then
    echo "Dostepne opcje skryptu:"
    echo "  --date        : Wyswietla dzisiejsza date"
    echo "  --logs [n]    : Tworzy n plikow log (domyslnie 100)"
    echo "  --help        : Wyswietla ten komunikat pomocy"
fi
