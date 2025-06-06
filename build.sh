#!/bin/bash
set -e

echo "Building Zed Elvish Extension..."

# Check if we're in the right directory
if [ ! -f "extension.toml" ]; then
    echo "Error: extension.toml not found. Please run this script from the extension directory."
    exit 1
fi

# This is a pure Tree-sitter language extension - no Rust compilation needed
echo "Pure Tree-sitter extension - no compilation required"

# Validate extension.toml
echo "Validating extension configuration..."
if ! grep -q "^id = " extension.toml; then
    echo "Error: extension.toml missing required 'id' field"
    exit 1
fi

if ! grep -q "^name = " extension.toml; then
    echo "Error: extension.toml missing required 'name' field"
    exit 1
fi

if ! grep -q "^version = " extension.toml; then
    echo "Error: extension.toml missing required 'version' field"
    exit 1
fi

# Check for required language files
echo "Checking language files..."
if [ ! -d "languages/elvish" ]; then
    echo "Error: languages/elvish directory not found"
    exit 1
fi

if [ ! -f "languages/elvish/config.toml" ]; then
    echo "Error: languages/elvish/config.toml not found"
    exit 1
fi

if [ ! -f "languages/elvish/highlights.scm" ]; then
    echo "Error: languages/elvish/highlights.scm not found"
    exit 1
fi

# Test the example file syntax
if [ -f "example.elv" ]; then
    echo "Example Elvish file found: example.elv"
    echo "First few lines:"
    head -5 example.elv
fi

echo ""
echo "✅ Extension build completed successfully!"
echo ""
echo "To install this extension in Zed:"
echo "1. Open Zed"
echo "2. Open the Extensions panel (Cmd+Shift+X / Ctrl+Shift+X)"
echo "3. Click 'Install Dev Extension'"
echo "4. Select this directory: $(pwd)"
echo ""
echo "To test the extension:"
echo "1. Open example.elv in Zed"
echo "2. Verify syntax highlighting is working"
echo "3. Test bracket matching and indentation"