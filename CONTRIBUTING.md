# Contributing to LCARS

Thank you for your interest in contributing to LCARS!

## Development Setup

### Prerequisites

- [Nix](https://nixos.org/download.html)
- [devenv](https://devenv.sh/getting-started/)
- [direnv](https://direnv.net/) (optional but recommended)

### Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/b4nst/lcars.git
   cd lcars
   ```

2. Enter the development environment:
   ```bash
   devenv shell
   ```
   
   Or with direnv:
   ```bash
   direnv allow
   ```


## Monorepo Structure

This project uses a Cargo workspace, with the development environment and tasks managed by [devenv](https://devenv.sh/). Projects are organized as:

- `apps/lcars` - Rust application (backend + HTMX frontend)
- `packages/` - Shared packages

## Development Workflow

### Running in Development Mode

```bash
devenv up
```

### Building

```bash
# Build specific project
devenv tasks run lcars:build
devenv tasks run soulseek-protocol:build
```

### Testing

```bash
# lcars tests
devenv tasks run lcars:test

# lcars integration tests
devenv tasks run lcars:test-integration

# Everything CI runs (build, check, test, fmt-check, clippy)
devenv tasks run ci:all
```

### Code Quality

```bash
# Format code
devenv tasks run lcars:fmt

# Run clippy
devenv tasks run lcars:clippy
```

### Tasks

Tasks are defined in `devenv.nix` and namespaced per project (`lcars:*`, `soulseek-protocol:*`):

```bash
# List all tasks and their dependencies
devenv tasks list
```

## Submitting Changes

1. Create a new branch for your feature/fix
2. Make your changes
3. Run tests and linting
4. Commit your changes with clear commit messages
5. Push to your fork and submit a pull request

## Code Style

- **Rust**: Follow standard Rust formatting (use `cargo fmt`)
- **TypeScript/JavaScript**: Follow Next.js conventions
- Write clear, descriptive commit messages
- Keep PRs focused on a single feature or fix

## Questions?

Feel free to open an issue for any questions or concerns!
