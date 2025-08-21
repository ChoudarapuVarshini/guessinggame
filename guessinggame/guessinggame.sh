#!/bin/bash

function get_file_count {
  echo $(ls -1 | wc -l)
}

echo "Welcome to the Guessing Game!"
echo "Can you guess how many files are in the current directory?"

actual_count=$(get_file_count)
guess=-1

while [[ $guess -ne $actual_count ]]
do
  read -p "Enter your guess: " guess
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
  elif [[ $guess -lt $actual_count ]]; then
    echo "Too low!"
  elif [[ $guess -gt $actual_count ]]; then
    echo "Too high!"
  else
    echo "Congratulations! You guessed correctly."
  fi
done
