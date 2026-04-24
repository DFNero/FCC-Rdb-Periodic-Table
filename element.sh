#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"


if [[ -z $1 ]]; 
then
  echo "Please provide an element as an argument."
  exit 0
fi

# put as argument
INPUT_ELEMENT=$1

if [[ $INPUT_ELEMENT =~ ^[0-9]+$ ]];
then
  QUERY="atomic_number = $INPUT_ELEMENT"
elif [[ $INPUT_ELEMENT =~ ^[A-Z][a-z]?$ ]];
then
  QUERY="symbol = '$INPUT_ELEMENT'"
else
  QUERY="name = '$INPUT_ELEMENT'"
fi


SHOW=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE $QUERY")

if [[ -z $SHOW ]]; 
then
  echo "I could not find that element in the database."
else
  echo "$SHOW" | while IFS="|" read AN NAME SYMBOL TYPE MASS MELT BOIL
  do
    echo "The element with atomic number $AN is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  done
fi