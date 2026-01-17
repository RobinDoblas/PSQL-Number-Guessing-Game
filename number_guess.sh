#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
# generate random number
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# take username
echo "Enter your username:"
read USERNAME

# check username in database
USER=$($PSQL "SELECT user_id, name, games_played, best_game FROM users WHERE name='$USERNAME';")

IFS="|" read ID NAME GAMES_PLAYED BEST_GAME<<< "$USER"

if [[ -z $ID ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  ADD_USER_RESULT=$($PSQL "INSERT INTO users(name, games_played) VALUES('$USERNAME', 0)")
  ID=$($PSQL "SELECT user_id FROM users WHERE name='$USERNAME';")
else
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# check secret number
echo "Guess the secret number between 1 and 1000:"
read NUMBER

# check type
until [[ $NUMBER =~ ^[0-9]+$ ]]
do
  echo "That is not an integer, guess again:"
  read NUMBER
done

NUMBER_OF_GUESSES=1
while [[ $NUMBER -ne $SECRET_NUMBER ]]
do
  (( NUMBER_OF_GUESSES++ ))
  if [[ $NUMBER -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
    read NUMBER
  elif [[ $NUMBER -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
    read NUMBER
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

# alter games_played and best_game
ADD_GAMES_PLAYED_RESULT=$($PSQL "UPDATE users SET games_played=games_played + 1 WHERE user_id=$ID;")

if [[ $BEST_GAME -eq 0 ]] || [[ $BEST_GAME -gt $NUMBER_OF_GUESSES ]]
then
  ADD_BEST_GAME_RESULT=$($PSQL "UPDATE users SET best_game=$NUMBER_OF_GUESSES WHERE user_id=$ID;")
fi