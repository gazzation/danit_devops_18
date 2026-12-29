#!/usr/bin/env bash

number=$((RANDOM % 100 + 1))
max_attempts=5

for ((attempt = 1; attempt <= max_attempts; attempt++)); do
	read -r -p "Guess a number between 1 and 100: " guess

	if [[ "$guess" =~ ^[0-9]+$ ]]; then
		if ((guess == number)); then
			echo "Congratulations! You guessed the right number."
			exit 0
		elif ((guess > number)); then
			echo "Too high"
		else
			echo "Too low"
		fi
	else
		echo "Please enter a valid number."
	fi
done

echo "Sorry, you've run out of attempts. The correct number was $number"
