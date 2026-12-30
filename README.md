# Elvish Language Extension for Zed

![A sea shell with pointed elf ears](https://raw.githubusercontent.com/trieloff/zed-elvish/main/docs/hero.webp)

This extension adds support for the [Elvish shell](https://elv.sh/) programming language to the [Zed editor](https://zed.dev/).

## Features

- Syntax highlighting for Elvish scripts
- Bracket matching and auto-closing
- Code indentation
- File outline/structure view
- Support for `.elv` files and files with `#!/usr/bin/elvish` shebang

## Installation

### From Extensions Gallery (Coming Soon)

Once published, you can install this extension directly from Zed's extension gallery:

1. Open Zed
2. Go to Extensions (Cmd+Shift+X / Ctrl+Shift+X)
3. Search for "Elvish"
4. Click Install

### Development Installation

To install this extension locally for development:

1. Clone this repository
2. Open Zed
3. Go to Extensions
4. Click "Install Dev Extension"
5. Select the `zed-elvish` directory

## Supported File Types

- `.elv` - Elvish script files
- Files with `#!/usr/bin/elvish` or similar shebangs

## Language Features

### Syntax Highlighting

The extension provides comprehensive syntax highlighting for:

- Keywords (`if`, `else`, `while`, `for`, `try`, `catch`, `fn`, etc.)
- Comments (lines starting with `#`)
- Strings (single and double quoted)
- Numbers (integers, floats, rationals)
- Variables (`$variable`, `@variable`)
- Built-in constants and functions
- Operators and punctuation
- Command arguments and options
- Pipeline operators (`|`)
- Redirection operators (`>`, `<`, `>>`, etc.)

### Code Structure

The extension provides an outline view that shows:

- Function definitions
- Variable declarations
- Control flow structures (if, while, for, try)
- Commands

### Indentation

Automatic indentation is provided for:

- Control structures (`if`, `while`, `for`, `try` blocks)
- Function definitions and lambda blocks
- Lists and maps
- Output and exception captures

## About Elvish

Elvish is a friendly interactive shell and an expressive programming language. It runs on Linux, BSDs, macOS and Windows. Despite its pre-1.0 status, it is already suitable for most daily interactive use.

Learn more at [elv.sh](https://elv.sh/).

## Architecture

This is a pure Tree-sitter language extension that provides language support through:

- **Tree-sitter Grammar**: Uses the official [tree-sitter-elvish](https://github.com/elves/tree-sitter-elvish) grammar
- **Query Files**: Custom Tree-sitter queries for syntax highlighting, indentation, and structure
- **Language Configuration**: File associations, comment patterns, and editor behavior

No custom Rust code is required - the extension works entirely through Tree-sitter integration.

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## License

This extension is released under the MIT License. See LICENSE file for details.

The tree-sitter grammar is provided by the [tree-sitter-elvish](https://github.com/elves/tree-sitter-elvish) project under the 0BSD license.