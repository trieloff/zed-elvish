# Contributing to Zed Elvish Extension

Thank you for your interest in contributing to the Zed Elvish extension! This document provides guidelines for contributing to the project.

## Getting Started

### Prerequisites

- [Zed Editor](https://zed.dev/) installed

- Git for version control

### Setting Up the Development Environment

1. Fork this repository
2. Clone your fork:
   ```bash
   git clone https://github.com/your-username/zed-elvish.git
   cd zed-elvish
   ```
3. Install the extension as a dev extension in Zed:
   - Open Zed
   - Go to Extensions (Cmd+Shift+X / Ctrl+Shift+X)
   - Click "Install Dev Extension"
   - Select the `zed-elvish` directory

## Project Structure

```
zed-elvish/
├── extension.toml          # Extension metadata

├── languages/
│   └── elvish/
│       ├── config.toml    # Language configuration
│       ├── highlights.scm # Syntax highlighting queries
│       ├── brackets.scm   # Bracket matching queries
│       ├── indents.scm    # Indentation rules
│       ├── outline.scm    # Code structure queries
│       ├── textobjects.scm # Text objects for Vim mode
│       └── injections.scm # Language injection rules
├── example.elv            # Example Elvish script for testing
└── README.md
```

## Types of Contributions

### 1. Syntax Highlighting Improvements

The syntax highlighting is defined in `languages/elvish/highlights.scm` using Tree-sitter queries. You can improve highlighting by:

- Adding new patterns for better syntax recognition
- Fixing highlighting issues with specific Elvish constructs
- Adding support for new Elvish language features

### 2. Tree-sitter Grammar Updates

If the upstream tree-sitter-elvish grammar is updated:

1. Update the `rev` field in `extension.toml`
2. Test the extension with the new grammar
3. Update queries if needed to match grammar changes

### 3. Language Configuration

Improve the language configuration in `languages/elvish/config.toml`:

- File associations
- Comment patterns
- Bracket definitions
- Word character definitions

### 4. Query Improvements

Enhance various Tree-sitter queries:

- **Bracket matching** (`brackets.scm`): Improve bracket pair detection
- **Indentation** (`indents.scm`): Better auto-indentation rules
- **Code outline** (`outline.scm`): Improve structure view
- **Text objects** (`textobjects.scm`): Better Vim mode support

### 5. Future Extensions

This is currently a pure Tree-sitter language extension. Future enhancements could include:

- Language server integration (would require adding Rust code)
- Custom commands
- Advanced formatting options

## Testing Your Changes

1. Make your changes to the relevant files
2. Run the build script to validate:
   ```bash
   ./build.sh
   ```
3. Test in Zed:
   - Open `example.elv` or create your own Elvish files
   - Verify syntax highlighting works correctly
   - Test bracket matching and indentation
   - Check the code outline/structure view

## Submitting Changes

### Before Submitting

- [ ] Test your changes thoroughly
- [ ] Update documentation if needed
- [ ] Add examples to `example.elv` if introducing new features
- [ ] Run the build script successfully

### Pull Request Process

1. Create a new branch for your feature:
   ```bash
   git checkout -b feature/your-feature-name
   ```
2. Make your changes and commit them:
   ```bash
   git add .
   git commit -m "Description of your changes"
   ```
3. Push to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
4. Open a pull request against the main repository

### Pull Request Guidelines

- **Title**: Use a clear, descriptive title
- **Description**: Explain what changes you made and why
- **Testing**: Describe how you tested your changes
- **Screenshots**: Include before/after screenshots for visual changes

## Extension Architecture

This extension uses a pure Tree-sitter approach, which means:

- No custom Rust compilation required
- Language support through Tree-sitter grammar and queries
- Fast installation and updates
- Cross-platform compatibility

## Tree-sitter Query Development

### Understanding Tree-sitter Queries

Tree-sitter queries use S-expressions to match syntax tree patterns. Here are some common patterns:

```scheme
;; Match a specific node type
(function_definition) @function

;; Match with field names
(function_definition
  name: (identifier) @name)

;; Match with predicates
((variable (identifier) @boolean)
 (#any-of? @boolean "true" "false"))

;; Capture groups
(command
  head: (identifier) @function
  argument: (_) @parameter)
```

### Testing Queries

You can test Tree-sitter queries using the Tree-sitter CLI:

1. Install tree-sitter CLI: `npm install -g tree-sitter-cli`
2. Clone the grammar: `git clone https://github.com/elves/tree-sitter-elvish`
3. Test queries: `tree-sitter query path/to/query.scm path/to/file.elv`

## Resources

- [Zed Extension Documentation](https://zed.dev/docs/extensions)
- [Tree-sitter Documentation](https://tree-sitter.github.io/tree-sitter/)
- [Elvish Language Specification](https://elv.sh/ref/language.html)
- [Tree-sitter Elvish Grammar](https://github.com/elves/tree-sitter-elvish)

## Getting Help

- Open an issue for bug reports or feature requests
- Start a discussion for questions about contributing
- Check existing issues and pull requests before creating new ones

## Code of Conduct

This project follows the standard open source code of conduct. Please be respectful and inclusive in all interactions.

## License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project (MIT License).