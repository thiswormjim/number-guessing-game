#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=number_guess -q --no-align --tuples-only -c"

echo -e "Enter your username:"
read var1

RETURNING_USER=$($PSQL "SELECT username FROM user_data WHERE username = '$var1';")
BEST_GAME=$($PSQL "SELECT best_game FROM user_data WHERE username = '$RETURNING_USER';")
NUMBER_OF_GAMES=$($PSQL "SELECT games_played FROM user_data WHERE username = '$var1';")

if [[ $RETURNING_USER ]]
  then echo -e "Welcome back, $RETURNING_USER! You have played $NUMBER_OF_GAMES games, and your best game took $BEST_GAME guesses."
  else echo $($PSQL "INSERT INTO user_data(username, games_played, best_game) VALUES('$var1', 0, 0)")
       echo -e "Welcome, $var1! It looks like this is your first time here."
fi

$PSQL "UPDATE user_data SET games_played = games_played + 1 WHERE username = '$var1';"

SECRET_NUMBER=$(( RANDOM % 1000 ))

#echo "$SECRET_NUMBER is the secret number!"

NUM_GUESSES=0

echo -e "Guess the secret number between 1 and 1000:"
read GUESSED_NUMBER
((NUM_GUESSES++))

while (( GUESSED_NUMBER != SECRET_NUMBER ))
do
  if [[ $GUESSED_NUMBER =~ ^[0-9]+$ ]]
  then
    if (( GUESSED_NUMBER > SECRET_NUMBER ))
    then echo -e "It's lower than that, guess again:"               
    else echo -e "It's higher than that, guess again:"
    fi
  else echo -e "That is not an integer, guess again:"
  fi
echo -e "Guess the secret number between 1 and 1000:"
read GUESSED_NUMBER
((NUM_GUESSES++))
done

if [[ -z $RETURNING_USER ]]
then $PSQL "UPDATE user_data SET best_game = $NUM_GUESSES WHERE username = '$var1';"
else 
  if (( NUM_GUESSES < BEST_GAME ))
  then $PSQL "UPDATE user_data SET best_game = $NUM_GUESSES WHERE username = '$RETURNING_USER';"
  fi
fi

echo -e "You guessed it in $NUM_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

