#!/bin/bash
# This script calculates simple interest given principal,
# annual rate of interest, and time period in years.
#
# Formula:
#   Simple Interest = (p * t * r) / 100
#
# Input:
#   p, principal amount
#   r, annual rate of interest (percentage)
#   t, time period in years
#
# Output:
#   simple interest = p * t * r / 100

echo "Enter the principal:"
read -r p

echo "Enter rate of interest per year:"
read -r r

echo "Enter time period in years:"
read -r t

# Validate that all inputs are non-negative numbers (integers or decimals)
number_regex='^[0-9]+(\.[0-9]+)?$'
if ! [[ "$p" =~ $number_regex && "$r" =~ $number_regex && "$t" =~ $number_regex ]]; then
  echo "Error: Please enter valid non-negative numeric values for principal, rate, and time." >&2
  exit 1
fi

s=$(awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN { printf "%.2f", (p * t * r) / 100 }')

echo "The simple interest is:"
echo "$s"
