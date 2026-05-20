#!/bin/bash

if [ "$1" == "--date" ]; then
    date
elif [ "$1" == "--logs" ]; then
    # Sprawdzamy, czy uzytkownik podal drugi argument
    if [ -z "$2" ]; then
        LICZBA=100
    else
        LICZBA=$2
    fi

    # Petla tworzaca odpowiednia liczbe plikow
    for i in $(seq 1 $LICZBA); do
        echo "Nazwa pliku: log$i.txt, Skrypt: $0, Data: $(date)" > "log$i.txt"
    done
fi
