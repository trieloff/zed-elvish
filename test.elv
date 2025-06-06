#!/usr/bin/env elvish

# Simple test file for Elvish extension
echo "Hello, World!"

# Variable declaration
var name = "Elvish"
echo "Language: "$name

# Function definition
fn greet [person] {
  echo "Hello, "$person"!"
}

# Call function
greet "developer"

# Conditional
if $true {
  echo "Extension is working!"
}
