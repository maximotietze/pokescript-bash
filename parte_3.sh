#!/usr/bin/env bash
parte_3(){
#Me guardo la ubicacion del archivo parte_1.sh y la uso para ejecturarlo con el padron mio y un nombre de directorio
  RUTEO_PARTE_1=$(find . -type f -name "parte_1.sh")
  "$RUTEO_PARTE_1" 114228 "resultado"

# Ejecuto parte_2.sh mandando como parametro el archivo "resultado.txt" y redirecciono la salida a "output.txt"
  RUTEO_PARTE_2=$(find . -type f -name "parte_2.sh")
  RUTEO_RESULTADO=$(find . -type f -name "resultado.txt")
  "$RUTEO_PARTE_2" < "$RUTEO_RESULTADO" >> "output.txt"
}
parte_3