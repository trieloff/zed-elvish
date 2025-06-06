#!/bin/bash
set -e

echo "🔍 Validating Zed Elvish Extension..."
echo "=================================="

ERRORS=0
WARNINGS=0

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_error() {
    echo -e "${RED}❌ ERROR: $1${NC}"
    ((ERRORS++))
}

log_warning() {
    echo -e "${YELLOW}⚠️  WARNING: $1${NC}"
    ((WARNINGS++))
}

log_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

log_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Check if we're in the right directory
if [ ! -f "extension.toml" ]; then
    log_error "extension.toml not found. Please run this script from the extension directory."
    exit 1
fi

echo
echo "📋 Checking required files..."
echo "----------------------------"

# Check required files
required_files=(
    "extension.toml"
    "README.md"
    "LICENSE"
    "languages/elvish/config.toml"
    "languages/elvish/highlights.scm"
)

for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        log_success "$file exists"
    else
        log_error "Required file missing: $file"
    fi
done

# Check optional but recommended files
optional_files=(
    "languages/elvish/brackets.scm"
    "languages/elvish/indents.scm"
    "languages/elvish/outline.scm"
    "languages/elvish/textobjects.scm"
    "languages/elvish/injections.scm"
    "example.elv"
    "CONTRIBUTING.md"
    ".gitignore"
)

echo
echo "📝 Checking optional files..."
echo "----------------------------"

for file in "${optional_files[@]}"; do
    if [ -f "$file" ]; then
        log_success "$file exists"
    else
        log_warning "Optional file missing: $file"
    fi
done

echo
echo "🔧 Validating extension.toml..."
echo "-------------------------------"

# Validate extension.toml fields
required_fields=("id" "name" "version" "schema_version" "authors" "description")

for field in "${required_fields[@]}"; do
    if grep -q "^$field = " extension.toml; then
        log_success "$field field present"
    else
        log_error "Required field missing in extension.toml: $field"
    fi
done

# Check grammar configuration
if grep -q "\[grammars\.elvish\]" extension.toml; then
    log_success "Grammar configuration found"
    
    if grep -q "repository = " extension.toml; then
        log_success "Grammar repository specified"
    else
        log_error "Grammar repository not specified"
    fi
    
    if grep -q "rev = " extension.toml; then
        log_success "Grammar revision specified"
    else
        log_warning "Grammar revision not specified (may use default branch)"
    fi
else
    log_error "Grammar configuration missing"
fi

echo
echo "📄 Validating language config..."
echo "-------------------------------"

if [ -f "languages/elvish/config.toml" ]; then
    # Check language config fields
    lang_fields=("name" "grammar" "path_suffixes")
    
    for field in "${lang_fields[@]}"; do
        if grep -q "^$field = " languages/elvish/config.toml; then
            log_success "Language config has $field"
        else
            log_error "Language config missing: $field"
        fi
    done
    
    # Check for comment configuration
    if grep -q "line_comments = " languages/elvish/config.toml; then
        log_success "Line comments configured"
    else
        log_warning "Line comments not configured"
    fi
fi

echo
echo "🌳 Validating Tree-sitter queries..."
echo "-----------------------------------"

# Check highlights.scm syntax
if [ -f "languages/elvish/highlights.scm" ]; then
    if grep -q "@comment" languages/elvish/highlights.scm; then
        log_success "Comment highlighting configured"
    else
        log_warning "Comment highlighting may be missing"
    fi
    
    if grep -q "@keyword" languages/elvish/highlights.scm; then
        log_success "Keyword highlighting configured"
    else
        log_warning "Keyword highlighting may be missing"
    fi
    
    if grep -q "@string" languages/elvish/highlights.scm; then
        log_success "String highlighting configured"
    else
        log_warning "String highlighting may be missing"
    fi
    
    if grep -q "@function" languages/elvish/highlights.scm; then
        log_success "Function highlighting configured"
    else
        log_warning "Function highlighting may be missing"
    fi
fi

# Check brackets.scm
if [ -f "languages/elvish/brackets.scm" ]; then
    if grep -q "@open.*@close" languages/elvish/brackets.scm; then
        log_success "Bracket matching configured"
    else
        log_warning "Bracket matching may not be properly configured"
    fi
fi

# Check indents.scm
if [ -f "languages/elvish/indents.scm" ]; then
    if grep -q "@indent" languages/elvish/indents.scm; then
        log_success "Indentation rules configured"
    else
        log_warning "Indentation rules may be missing"
    fi
fi

echo
echo "🧪 Testing example file..."
echo "-------------------------"

if [ -f "example.elv" ]; then
    # Check if example file has Elvish shebang
    if head -1 example.elv | grep -q "elv"; then
        log_success "Example file has Elvish shebang"
    else
        log_warning "Example file missing Elvish shebang"
    fi
    
    # Check for various Elvish constructs
    constructs=("fn " "if " "for " "var " "set " "\$")
    found_constructs=0
    
    for construct in "${constructs[@]}"; do
        if grep -q "$construct" example.elv; then
            ((found_constructs++))
        fi
    done
    
    if [ $found_constructs -ge 3 ]; then
        log_success "Example file contains diverse Elvish constructs ($found_constructs/6)"
    else
        log_warning "Example file could include more Elvish constructs ($found_constructs/6)"
    fi
else
    log_warning "No example file found - consider adding example.elv for testing"
fi

echo
echo "📦 Checking extension type..."
echo "----------------------------"

if [ -f "Cargo.toml" ]; then
    log_info "Rust extension configuration found"
    
    if [ -f "src/lib.rs" ]; then
        log_success "Rust source code present"
        
        if grep -q "zed_extension_api" src/lib.rs; then
            log_success "Zed extension API imported"
        else
            log_warning "Zed extension API not imported in Rust code"
        fi
        
        if grep -q "register_extension!" src/lib.rs; then
            log_success "Extension registration macro found"
        else
            log_error "Extension registration macro missing"
        fi
    else
        log_warning "Cargo.toml present but src/lib.rs missing"
    fi
else
    log_success "Pure Tree-sitter language extension (no Rust compilation needed)"
fi

echo
echo "📊 Validation Summary"
echo "==================="
echo -e "Errors: ${RED}$ERRORS${NC}"
echo -e "Warnings: ${YELLOW}$WARNINGS${NC}"

if [ $ERRORS -eq 0 ]; then
    if [ $WARNINGS -eq 0 ]; then
        echo -e "${GREEN}🎉 Perfect! Extension validation passed with no issues.${NC}"
        exit 0
    else
        echo -e "${YELLOW}✨ Good! Extension validation passed with $WARNINGS warning(s).${NC}"
        echo -e "${BLUE}💡 Consider addressing warnings for a better extension.${NC}"
        exit 0
    fi
else
    echo -e "${RED}💥 Extension validation failed with $ERRORS error(s) and $WARNINGS warning(s).${NC}"
    echo -e "${BLUE}🔧 Please fix the errors before using the extension.${NC}"
    exit 1
fi