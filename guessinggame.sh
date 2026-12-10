#!/usr/bin/env bash
# File: guessinggame.sh
# A game where the user guesses the number of files in the current directory.

# Print the number of (non-hidden) entries in the current directory
count_files() {
  ls -1 | wc -l
}

# Return success only if the argument is a non-negative integer
is_number() {
  [[ $1 =~ ^[0-9]+$ ]]
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
  read -p "Enter your guess: " guess

  if ! is_number "$guess"
  then
    echo "Please enter a whole number (0 or more)."
  elif [[ $guess -lt $actual ]]
  then
    echo "Your guess is too low. Try again!"
  elif [[ $guess -gt $actual ]]
  then
    echo "Your guess is too high. Try again!"
  else
    echo "Congratulations! There are exactly $actual files in this directory."
    break
  fi
done
