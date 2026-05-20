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
elif [ "$1" == "--error" ] || [ "$1" == "-e" ]; then
    if [ -z "$2" ]; then
        LICZBA=100
    else
        LICZBA=$2
    fi
    for i in $(seq 1 $LICZBA); do
        mkdir -p "error$i"
        echo "error$i.txt" > "error$i/error$i.txt"
    done
elif [ "$1" == "--init" ]; then
    git clone https://github.com/mateusznowinski1205/Git-zadanie.git
    export PATH=$PATH:$(pwd)
    echo "Repozytorium sklonowane, a sciezka dodana do zmiennej PATH."
elif [ "$1" == "--help" ] || [ "$1" == "-h" ]; then
    echo "Dostepne opcje skryptu:"
    echo "  --date, -d    : Wyswietla dzisiejsza date"
    echo "  --logs, -l [n]: Tworzy n plikow log (domyslnie 100)"
    echo "  --error, -e [n]: Tworzy n folderow error (domyslnie 100)"
    echo "  --init        : Klonuje repozytorium"
    echo "  --help, -h    : Wyswietla ten komunikat pomocy"
fi
