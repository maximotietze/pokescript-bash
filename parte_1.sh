#!/usr/bin/env bash

checkear_parametros_recibidos(){
    if [ "$#" -ne 2 ]; then
        echo "no se pasaron 2 parametros"
        exit 1
    fi
}

buscar_directorio(){
    # me guardo el nombre del directorio y me busco como llegara allí.
    # Si la ruta esta vacia (-z $ruta) entonces creo el directorio, el archivo resultado.txt y me guardo como llegar al dir.
     directorio="$1"
     ruteo_directorio=$(find . -type d -name "$directorio")
    if [ -z "$ruteo_directorio" ]; then
        mkdir "$directorio"
        touch "$directorio/resultado.txt"
        ruteo_directorio=$(find . -type d -name "$directorio")
    else
        true > "$ruteo_directorio/resultado.txt"
    fi

    echo "$ruteo_directorio"
}
ruteos_archivos_pokemon(){
    # Como el enunciado me dice que los archivos csv pueden estar distribuidos en distintas carpetas, me busco como llegar a cada uno de ellos
    ruteo_archivo_pokemon_types=$(find . -type f -name "pokemon_types.csv")
    ruteo_archivo_pokemon=$(find . -type f -name "pokemon.csv")
    ruteo_archivo_pokemon_stats=$(find . -type f -name "pokemon_stats.csv")
}

filtra_pokemones_validos() {
    tipo_id_pokemon=$((( $1 % 18 ) + 1 ))
    minimo_estadistica_pokemon=$((( $1 % 100 ) + 350 ))
    valores_pokemones=$(grep -E "[0-9]{1,5}+,$tipo_id_pokemon,[0-9]" "$ruteo_archivo_pokemon_types" |  cut -d ',' -f 1)
    for id_pokemon in $valores_pokemones
        do
            # Me guardo las estadisticas de los pokemones
            nombre_pokemon=$(grep -E "^\b$id_pokemon\b+,[a-zA-Z]" "$ruteo_archivo_pokemon" | cut -d "," -f 2)
            stats_byId=$(grep -E "^\b$id_pokemon\b+,[0-9]" "$ruteo_archivo_pokemon_stats" | cut -d "," -f 3 )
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
checkear_parametros_recibidos "$@"
ruteo_carpeta=$(buscar_directorio "$2")
ruteos_archivos_pokemon
filtra_pokemones_validos $1