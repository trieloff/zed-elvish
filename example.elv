#!/usr/bin/env elvish

# Example Elvish script demonstrating various language features

# Variable declarations
var greeting = "Hello, World!"
var numbers = [1 2 3 4 5]
var config = [&name=elvish &version=0.20 &shell=$true]

# Function definition
fn greet [name]{
  echo $greeting", "$name"!"
}

# Conditional statements
if (> (count $numbers) 0) {
  echo "Numbers list is not empty"
} elif (== (count $numbers) 0) {
  echo "Numbers list is empty"
} else {
  echo "Something unexpected happened"
}

# Loops
for num $numbers {
  if (== (% $num 2) 0) {
    echo $num" is even"
  } else {
    echo $num" is odd"
  }
}

# Pipeline operations
echo $numbers | each [x]{ * $x $x } | put

# Exception handling
try {
  var result = (/ 10 0)
  echo "Result: "$result
} catch e {
  echo "Error occurred: "$e
} finally {
  echo "Cleanup complete"
}

# String operations
var text = 'Single quoted string'
var interpolated = "Double quoted with $greeting"

# Command with options
ls -la ~/

# Variable assignment and manipulation
set numbers = [$@numbers 6 7 8]
tmp temp_var = "temporary value"

# Wildcard and globbing
echo *.elv

# Lambda expressions
var square = [x]{ * $x $x }
echo ($square 5)

# Map iteration
for key [(keys $config)] {
  echo $key": "$config[$key]
}

# Function call
greet "Elvish user"