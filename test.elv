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

# JSON injection test
var json_config = '{"name": "test", "value": 123, "enabled": true}'
var json_array = '[1, 2, 3, "hello", {"nested": "object"}]'
echo "JSON config: "$json_config

# Regex injection test
var email_regex = '/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/'
var phone_regex = '/^\+?[1-9]\d{1,14}$/'
var url_regex = '/^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$/i'
echo "Email regex: "$email_regex

# Conditional
if $true {
  echo "Extension is working!"
}
