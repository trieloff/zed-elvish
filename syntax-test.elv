#!/usr/bin/env elvish

# Comprehensive syntax highlighting test for Elvish
# This file demonstrates all major language constructs

# =============================================================================
# COMMENTS AND DOCUMENTATION
# =============================================================================

# Single line comment
# TODO: This is a todo comment
# FIXME: This is a fixme comment

# =============================================================================
# VARIABLE DECLARATIONS AND ASSIGNMENTS
# =============================================================================

# Variable declarations
var name = "Elvish"
var version = 0.20
var enabled = $true
var disabled = $false
var empty = $nil

# Lists and arrays
var numbers = [1 2 3 4 5]
var strings = ["hello" "world" "elvish"]
var mixed = [1 "two" $true [nested list]]

# Maps/dictionaries
var config = [&name=elvish &version=0.20 &shell=$true]
var settings = [
  &debug=$false
  &log-level=info
  &output-dir="/tmp"
]

# Variable assignments
set name = "Updated Elvish"
tmp temp_var = "temporary value"

# Variable deletion
del temp_var

# =============================================================================
# FUNCTION DEFINITIONS
# =============================================================================

# Simple function
fn greet [name]{
  echo "Hello, "$name"!"
}

# Function with multiple parameters
fn add [x y]{
  + $x $y
}

# Function with rest parameters
fn sum [@numbers]{
  var total = 0
  for num $numbers {
    set total = (+ $total $num)
  }
  put $total
}

# Function variable (ends with ~)
var my-func~ = [x]{ * $x $x }

# =============================================================================
# CONTROL FLOW
# =============================================================================

# Conditional statements
if (> $version 0.19) {
  echo "Modern Elvish version"
} elif (== $version 0.19) {
  echo "Version 0.19"
} else {
  echo "Older version"
}

# While loop
var counter = 0
while (< $counter 5) {
  echo "Counter: "$counter
  set counter = (+ $counter 1)
} else {
  echo "Loop completed normally"
}

# For loop
for num $numbers {
  if (== (% $num 2) 0) {
    echo $num" is even"
  } else {
    echo $num" is odd"
  }
} else {
  echo "All numbers processed"
}

# For loop with map
for key [(keys $config)] {
  echo $key": "$config[$key]
}

# =============================================================================
# EXCEPTION HANDLING
# =============================================================================

try {
  var result = (/ 10 0)  # This will cause an error
  echo "Result: "$result
} catch e {
  echo "Error occurred: "$e[reason]
} else {
  echo "No error occurred"
} finally {
  echo "Cleanup code here"
}

# =============================================================================
# OPERATORS AND EXPRESSIONS
# =============================================================================

# Arithmetic operators
var a = (+ 5 3)     # Addition
var b = (- 10 4)    # Subtraction
var c = (* 6 7)     # Multiplication
var d = (/ 15 3)    # Division
var e = (% 17 5)    # Modulo

# Comparison operators
var gt = (> 5 3)        # Greater than
var gte = (>= 5 5)      # Greater than or equal
var lt = (< 2 8)        # Less than
var lte = (<= 4 4)      # Less than or equal
var eq = (== "a" "a")   # Equal
var neq = (!= "a" "b")  # Not equal

# String comparison operators
var str_lt = (<s "apple" "banana")   # String less than
var str_gte = (>=s "zebra" "alpha")  # String greater than or equal
var str_eq = (==s "test" "test")     # String equal
var str_neq = (!=s "foo" "bar")      # String not equal

# Logical operators
var and_result = (and $true $false)
var or_result = (or $true $false)
var coalesce_result = (coalesce $nil "default")

# =============================================================================
# STRINGS AND STRING OPERATIONS
# =============================================================================

# Different string types
var single_quoted = 'Single quoted string'
var double_quoted = "Double quoted string with $name interpolation"
var raw_string = 'Raw string with $no interpolation'

# String concatenation
var greeting = $name", welcome to Elvish!"

# =============================================================================
# LISTS AND MAPS
# =============================================================================

# List operations
var fruits = ["apple" "banana" "cherry"]
var first_fruit = $fruits[0]
var fruit_count = (count $fruits)

# List expansion
echo $@fruits  # Expand all elements

# Map operations
var person = [&name="John" &age=30 &city="New York"]
var person_name = $person[name]
var person_keys = (keys $person)

# =============================================================================
# PIPELINES AND COMMAND CHAINING
# =============================================================================

# Simple pipeline
echo $numbers | each [x]{ * $x $x } | put

# Complex pipeline with filtering
echo $fruits | each [fruit]{
  if (>s $fruit "b") {
    put $fruit
  }
} | count

# Command with redirection
echo "Hello World" > /tmp/test.txt
cat < /tmp/test.txt
echo "Appended" >> /tmp/test.txt

# =============================================================================
# LAMBDA EXPRESSIONS AND CLOSURES
# =============================================================================

# Simple lambda
var square = [x]{ * $x $x }
echo ($square 5)

# Lambda with multiple parameters
var multiply = [x y]{ * $x $y }
echo ($multiply 3 4)

# Lambda with closure
fn make-counter {
  var count = 0
  put []{
    set count = (+ $count 1)
    put $count
  }
}

var counter1 = (make-counter)
echo ($counter1)  # 1
echo ($counter1)  # 2

# =============================================================================
# COMMAND EXECUTION AND SUBSTITUTION
# =============================================================================

# Command execution
echo "Current directory: "(pwd)
echo "Files: "(ls)

# External commands
git status
ls -la ~/

# Command with arguments
ls -la /usr/bin | head -10

# =============================================================================
# WILDCARDS AND GLOBBING
# =============================================================================

# Simple wildcards
echo *.elv
echo **/*.txt
echo file?.txt

# =============================================================================
# IMPORTS AND MODULES
# =============================================================================

# Import statement
use re
use str
use path

# Using imported modules
echo (str:join ", " $fruits)
echo (path:base $pwd)

# =============================================================================
# SPECIAL VARIABLES AND CONSTANTS
# =============================================================================

# Built-in variables
echo "Arguments: "$args
echo "Process ID: "$pid
echo "Current directory: "$pwd
echo "Elvish version: "$version
echo "Build info: "$buildinfo
echo "Paths: "$paths

# Special constants
echo "Nil value: "$nil
echo "True value: "$true
echo "False value: "$false
echo "OK status: "$ok

# =============================================================================
# ADVANCED FEATURES
# =============================================================================

# Exception creation and handling
var custom_error = ?(fail "Custom error message")

# Return statement
fn early-return [condition]{
  if $condition {
    return "early"
  }
  put "normal"
}

# Multiple assignment
var @parts = (str:split ":" "a:b:c")

# Range operations
for i [(range 5)] {
  echo "Index: "$i
}

# IO port operations
echo "Error message" >&2

# =============================================================================
# FUNCTION CALLS AND INVOCATIONS
# =============================================================================

# Function calls
greet "Elvish Developer"
echo (add 10 20)
echo (sum 1 2 3 4 5)

# Method-style calls
$my-func~ 7

# Built-in function calls
echo (count $numbers)
echo (keys $config)
echo (all [x]{ > $x 0 } $numbers)
echo (has-key $config name)

# =============================================================================
# COMPLEX EXPRESSIONS
# =============================================================================

# Nested expressions
var complex = (+ (* 2 3) (/ 8 2))

# Conditional expression
var status = (if (> $version 0.19) { put "modern" } else { put "legacy" })

# Complex data structures
var nested_data = [
  &users=[
    [&name="Alice" &role="admin"]
    [&name="Bob" &role="user"]
  ]
  &config=[&debug=$true &timeout=30]
]

echo "Syntax highlighting test complete!"
