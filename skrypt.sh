#!/bin/bash

if [ "$1" == "--date" ] || [ "$1" == "-d" ]; then
    date
elif [ "$1" == "--logs" ] || [ "$1" == "-l" ]; then
    if [ -z "$2" ]; then
        LICZBA=100
    else
        LICZBA=$2
    fi
    for i in $(seq 1 $LICZBA); do
        echo "Nazwa pliku: log$i.txt, Skrypt: $0, Data: $(date)" > "log$i.txt"
    done
elif [ "$1" == "--help" ] || [ "$1" == "-h" ]; then
    echo "Dostepne opcje skryptu:"
    echo "  --date, -d    : Wyswietla dzisiejsza date"
    echo "  --logs, -l [n]: Tworzy n plikow log (domyslnie 100)"
    echo "  --help, -h    : Wyswietla ten komunikat pomocy"
elif [ "$1" == "--init" ]; then
    git clone https://github.com/mateusznowinski1205/Git-zadanie.git
    export PATH=$PATH:$(pwd)
    echo "Repozytorium sklonowane, a sciezka dodana do zmiennej PATH."
fi
