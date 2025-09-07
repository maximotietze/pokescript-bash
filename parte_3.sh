#!/usr/bin/env bash

script_parte_1(){
  RUTEO_PARTE_1=$(find . -type f -name "parte_1.sh")
  "$RUTEO_PARTE_1" 114228 "resultado"
}

script_parte_2(){
  RUTEO_PARTE_2=$(find . -type f -name "parte_2.sh")
  RUTEO_RESULTADO=$(find . -type f -name "resultado.txt")
  # Ejecuto parte_2.sh mandando como parametro el archivo "resultado.txt" y redirecciono la salida a "output.txt"
  "$RUTEO_PARTE_2" < "$RUTEO_RESULTADO" >> "output.txt"
}
script_parte_1
script_parte_2