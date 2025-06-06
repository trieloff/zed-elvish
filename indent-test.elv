#!/usr/bin/env elvish

# Indentation test file for Elvish extension
# This file tests various indentation scenarios

# Simple function definition
fn test-function [arg1 arg2] {
    echo "Function body should be indented"
    var result = (+ $arg1 $arg2)
    echo "Result: "$result
}

# Nested control structures
if $true {
    echo "First level if"
    if $false {
        echo "Nested if - should be double indented"
    } else {
        echo "Nested else - should be double indented"
        for i [(range 3)] {
            echo "Triple nested for loop: "$i
        }
    }
} elif $false {
    echo "Top level elif"
} else {
    echo "Top level else"
}

# While loop with else
var counter = 0
while (< $counter 3) {
    echo "Counter: "$counter
    set counter = (+ $counter 1)
} else {
    echo "While loop completed"
}

# For loop with complex body
for item ["apple" "banana" "cherry"] {
    echo "Processing: "$item
    if (==s $item "banana") {
        echo "Found banana!"
        try {
            echo "Trying something with "$item
        } catch e {
            echo "Error: "$e
        } finally {
            echo "Cleanup for "$item
        }
    }
}

# Exception handling
try {
    var risky = (/ 10 0)
    echo "This shouldn't print"
} catch error {
    echo "Caught error: "$error[reason]
    if (!=s $error[reason] "") {
        echo "Error has a reason"
    }
} finally {
    echo "Always executed"
}

# Lambda expressions
var square = [x] {
    * $x $x
}

var complex-lambda = [a b c] {
    var temp = (+ $a $b)
    if (> $temp 0) {
        * $temp $c
    } else {
        put 0
    }
}

# Multi-line assignments
var long-list = [
    "item1"
    "item2" 
    "item3"
    "item4"
]

var config = [
    &name="test"
    &version=1.0
    &settings=[
        &debug=$true
        &verbose=$false
    ]
]

# Pipeline operations
echo ["a" "b" "c"] |
    each [x] {
        str:to-upper $x
    } |
    str:join ", "

# Complex nested structures
var data = [
    &users=[
        [&name="Alice" &permissions=["read" "write"]]
        [&name="Bob" &permissions=["read"]]
    ]
    &groups=[
        [&name="admin" &members=["Alice"]]
        [&name="users" &members=["Alice" "Bob"]]
    ]
]

# Function with complex parameter handling
fn process-data [@items &verbose=$false] {
    if $verbose {
        echo "Processing "(count $items)" items"
    }
    
    for item $items {
        if (has-key $item "name") {
            echo "Processing: "$item[name]
            
            if (has-key $item "permissions") {
                for perm $item[permissions] {
                    echo "  Permission: "$perm
                }
            }
        }
    }
}

# Call the function
process-data $data[users] &verbose=$true

# Multi-line command with continuation
ls -la |
    grep "\.elv$" |
    head -5

echo "Indentation test complete"