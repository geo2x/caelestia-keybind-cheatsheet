# Contributing to Caelestia Keybind Cheatsheet

Thank you for your interest in contributing! This document outlines our security-focused development practices.

## Security First

All contributions must follow these security guidelines:

### 1. Shell Script Security
- Always use `set -euo pipefail` at the top of scripts
- Quote all variables: `"${VAR}"` not `$VAR`
- Validate all inputs and paths
- Use `readonly` for constants
- Implement proper error handling
- Add cleanup traps for temporary files

### 2. Path Security
- Never use user-supplied paths directly
- Validate paths are within expected directories
- Use absolute paths when possible
- Prevent directory traversal attacks

### 3. Input Validation
- Sanitize all external inputs
- Validate file existence and permissions
- Check command exit codes
- Validate data formats (JSON, hex colors, etc.)

### 4. Temporary Files
- Use `mktemp` for temporary file creation
- Set restrictive permissions (600/700)
- Always clean up with trap handlers
- Never use predictable filenames

### 5. Dependency Management
- Verify all dependencies exist before use
- Use official package repositories only
- Document all required dependencies

## Code Review Checklist

Before submitting a PR, ensure:

- [ ] All shell scripts use `set -euo pipefail`
- [ ] All variables are quoted
- [ ] Input validation is present
- [ ] No command injection vulnerabilities
- [ ] No path traversal vulnerabilities
- [ ] Temporary files are handled securely
- [ ] Error messages don't leak sensitive info
- [ ] Code has been tested locally
- [ ] ShellCheck passes with no warnings
- [ ] Documentation is updated

## Testing

Test your changes:

```bash
# Install ShellCheck
sudo pacman -S shellcheck

# Check all scripts
shellcheck *.sh scripts/*.sh

# Test installation
./install.sh

# Test functionality
# Press Super+F1 to verify

# Test uninstallation
./uninstall.sh
```

## Reporting Issues

### Security Issues
**DO NOT** open public issues for security vulnerabilities. Email maintainers directly.

### Bug Reports
Include:
- OS and version
- Shell version
- Steps to reproduce
- Expected vs actual behavior
- Relevant logs/screenshots

### Feature Requests
- Describe the use case
- Explain why it benefits users
- Consider security implications
- Suggest implementation approach

## Pull Request Process

1. Fork the repository
2. Create a feature branch
3. Make your changes following security guidelines
4. Test thoroughly
5. Update documentation
6. Submit PR with clear description
7. Address review feedback

## Code Style

- Use 4 spaces for indentation
- Keep lines under 100 characters
- Use meaningful variable names
- Add comments for complex logic
- Follow existing code patterns

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

## Questions?

Open a discussion or issue for non-security questions.
