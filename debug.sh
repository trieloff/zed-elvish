#!/bin/bash
set -e

echo "🐛 Zed Elvish Extension Debug Script"
echo "===================================="

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_error() {
    echo -e "${RED}❌ ERROR: $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠️  WARNING: $1${NC}"
}

log_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

log_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

echo
echo "📂 Checking file structure..."
echo "-----------------------------"

# Check if extension files exist
if [ -f "extension.toml" ]; then
    log_success "extension.toml found"
    echo "   Content preview:"
    head -10 extension.toml | sed 's/^/   /'
else
    log_error "extension.toml not found"
fi

echo

if [ -d "languages/elvish" ]; then
    log_success "languages/elvish directory found"
    echo "   Contents:"
    ls -la languages/elvish/ | sed 's/^/   /'
else
    log_error "languages/elvish directory not found"
fi

echo

if [ -d "grammars" ]; then
    log_success "grammars directory found (created by Zed)"
    echo "   Contents:"
    ls -la grammars/ | sed 's/^/   /'
else
    log_warning "grammars directory not found - extension may not be installed"
fi

echo
echo "🔧 Checking language configuration..."
echo "------------------------------------"

if [ -f "languages/elvish/config.toml" ]; then
    log_success "config.toml found"
    echo "   Content:"
    cat languages/elvish/config.toml | sed 's/^/   /'
else
    log_error "config.toml not found"
fi

echo
echo "🎨 Checking syntax highlighting..."
echo "---------------------------------"

if [ -f "languages/elvish/highlights.scm" ]; then
    log_success "highlights.scm found"
    echo "   Size: $(wc -l < languages/elvish/highlights.scm) lines"
    echo "   First few lines:"
    head -5 languages/elvish/highlights.scm | sed 's/^/   /'
else
    log_error "highlights.scm not found"
fi

echo
echo "📝 Testing example files..."
echo "---------------------------"

test_files=("example.elv" "test.elv")
for file in "${test_files[@]}"; do
    if [ -f "$file" ]; then
        log_success "$file found"
        echo "   First line: $(head -1 "$file")"
        echo "   File size: $(wc -l < "$file") lines"
    else
        log_warning "$file not found"
    fi
done

echo
echo "🔍 Diagnosing potential issues..."
echo "--------------------------------"

# Check for common issues

# 1. Check if grammar name matches
grammar_name=$(grep '^grammar = ' languages/elvish/config.toml 2>/dev/null | cut -d'"' -f2)
extension_grammar=$(grep '\[grammars\.' extension.toml 2>/dev/null | sed 's/\[grammars\.//;s/\]//')

if [ "$grammar_name" = "$extension_grammar" ]; then
    log_success "Grammar name matches between config.toml ($grammar_name) and extension.toml ($extension_grammar)"
else
    log_error "Grammar name mismatch: config.toml='$grammar_name', extension.toml='$extension_grammar'"
fi

# 2. Check for file extension configuration
if grep -q 'path_suffixes.*elv' languages/elvish/config.toml 2>/dev/null; then
    log_success "File extension '.elv' is configured"
else
    log_warning "File extension '.elv' may not be properly configured"
fi

# 3. Check if highlights.scm has basic patterns
if [ -f "languages/elvish/highlights.scm" ]; then
    if grep -q '@comment\|@string\|@keyword' languages/elvish/highlights.scm; then
        log_success "Basic highlight patterns found in highlights.scm"
    else
        log_warning "No basic highlight patterns found in highlights.scm"
    fi
fi

echo
echo "💡 Troubleshooting suggestions..."
echo "--------------------------------"

echo "1. Try restarting Zed completely"
echo "2. In Zed, try manually setting the language:"
echo "   - Open your .elv file"
echo "   - Use Cmd+Shift+P (or Ctrl+Shift+P)"
echo "   - Type 'Select Language' and choose it"
echo "   - Look for 'Elvish' in the dropdown"
echo "3. Check Zed's developer console for errors:"
echo "   - View > Toggle Developer Tools"
echo "   - Look for any error messages"
echo "4. Try creating a new .elv file with simple content:"
echo "   echo 'hello world'"
echo "   # this is a comment"

echo
echo "🏥 Extension health check complete!"
echo "If the extension still doesn't work after trying the suggestions above,"
echo "please share the output of this script for further debugging."