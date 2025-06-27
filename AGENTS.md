# AGENTS.md

## Commands
- `npm install` to install dependencies
- `npm run build` to build the project
- `npm run lint` to check code style
- `npm test` to run all tests
- `npm test -- <test-file>` to run a specific test
- `./build.sh` to validate changes (from CONTRIBUTING.md)

## Code Style
- Follow Airbnb JavaScript style guide
- Use Prettier for formatting
- TypeScript required for new files
- Consistent naming: `camelCase` for variables, `PascalCase` for components
- Error handling: Use try/catch and proper error messages
- Respect Tree-sitter query patterns (from CONTRIBUTING.md)

## Contribution Guidelines
- Test changes in Zed Editor
- Update queries in `languages/elvish/` for syntax improvements
- Follow CONTRIBUTING.md's structure and testing procedures
- Use `./build.sh` for validation

## Notes
- Reference CONTRIBUTING.md for detailed setup and testing steps
- Adjust commands based on package.json scripts