#!/usr/bin/env bash

parte_2(){
while IFS= read -r pokemon; do
   echo "----------"
   # Como el enunciado me dice que los archivos csv pueden estar distribuidos en distintas carpetas, me busco como llegar a cada uno de ellos.
   ruteo_archivo_pokemon_abilities=$(find . -type f -name "pokemon_abilities.csv")
   ruteo_arhivo_ability_names=$(find . -type f -name "ability_names.csv")
   ruteo_archivo_pokemon=$(find . -type f -name "pokemon.csv")
   # Me traigo la informacion general del pokemon y luego la voy desglosando para mostrar la información.
   info_pokemon_general=$(grep -E "[0-9]{1,5},\b$pokemon\b,"  "$ruteo_archivo_pokemon")
   id_pokemon=$(echo "$info_pokemon_general" | cut -d ',' -f 1)
   abilities_id=$(grep -E "^\b$id_pokemon\b+," "$ruteo_archivo_pokemon_abilities" | cut -d ',' -f 2)
   peso_pokemon=$(echo "$info_pokemon_general" | cut -d ',' -f 5)
   peso_pokemon_kg=$((peso_pokemon / 10))
   altura_pokemon=$(echo "$info_pokemon_general" | cut -d "," -f 4)
   altura_pokemon_cm=$((altura_pokemon * 10))
   echo "Pokemon: $pokemon" 
   echo "Altura: $altura_pokemon_cm centimetros"
   echo "Peso: $peso_pokemon_kg kilos"
   echo "Habilidades":
      for ability_id in $abilities_id
      do
         ability_name=$(grep -E "^\b$ability_id\b+,7" "$ruteo_arhivo_ability_names" | cut -d ',' -f 3)
         echo "* $ability_name"
      done
      echo "----------"
done 
}
parte_2