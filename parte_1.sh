#!/usr/bin/env bash

parte_1() {
    # si el directorio ya existe simplemente me busco como llegar allí
    ruteo_carpeta=$(find . -type d -name "$2")
    if  [ -z "$ruteo_carpeta" ];then
    # si no existe el directorio, lo creo, luego añado el archivo y finalmente me guardo el route hacia el directorio
        mkdir $2
        touch "$2/resultado.txt"
        ruteo_carpeta=$(find . -type d -name "$2")
    else
    # si el directorio existe, simplemente lo limpio
        true > "$ruteo_carpeta/resultado.txt"
    fi 
    tipo_id_pokemon=$((( $1 % 18 ) + 1 ))
    minimo_estadistica_pokemon=$((( $1 % 100 ) + 350 ))
    # Como el enunciado me dice que los archivos csv pueden estar distribuidos en distintas carpetas, me busco como llegar a cada uno de ellos
    ruteo_archivo_pokemon_types=$(find . -type f -name "pokemon_types.csv")
    ruteo_archivo_pokemon=$(find . -type f -name "pokemon.csv")
    ruteo_archivo_pokemon_stats=$(find . -type f -name "pokemon_stats.csv")
    valores_pokemones=$(grep -E "[0-9]{1,5}+,$tipo_id_pokemon,[0-9]" "$ruteo_archivo_pokemon_types" |  cut -d ',' -f 1)
    for id_pokemon in $valores_pokemones
        do
            nombre_pokemon=$(grep -E "^\\b$id_pokemon\\b+,[a-zA-Z]" "$ruteo_archivo_pokemon" | cut -d "," -f 2)
            stats_byId=$(grep -E "^\\b$id_pokemon\\b+,[0-9]" "$ruteo_archivo_pokemon_stats" | cut -d "," -f 3 )
            suma_total=0
            for estadistica_pokemon in $stats_byId
                do
                    suma_total=$(( estadistica_pokemon + $suma_total ))
                done
            if [ $suma_total -ge $minimo_estadistica_pokemon ];then
                echo "$nombre_pokemon" >> "$ruteo_carpeta/resultado.txt"
            fi
        done
}
parte_1 $1 $2
