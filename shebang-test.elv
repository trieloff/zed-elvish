#!/usr/bin/env elvish

# This is a test file to verify shebang detection
# It should be automatically recognized as an Elvish file

echo "Hello from Elvish!"
put "This file has a shebang"

# Test some Elvish-specific syntax
var name = "World"
echo "Hello, "$name"!"

# Lambda function
var greet = {|name| echo "Greetings, "$name"!" }
$greet "Zed user"