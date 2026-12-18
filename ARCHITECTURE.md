# LCARS Monorepo Boilerplate

This document describes the monorepo setup created for the LCARS project.

## Overview

The LCARS project is set up as a monorepo using a Cargo workspace, with [devenv](https://devenv.sh/) for the development environment and task orchestration:
- **LCARS App**: Rust service using Axum framework with HTMX frontend
- **Development Environment**: devenv (`devenv.nix`)

## Directory Structure

```
lcars/
├── .github/
│   └── workflows/
│       └── ci.yml              # GitHub Actions CI pipeline
├── apps/
│   └── lcars/                  # Rust application (backend + HTMX frontend)
│       ├── src/
│       │   └── main.rs         # Axum server
│       ├── templates/          # Askama HTML templates
│       ├── static/             # Static assets (CSS, JS)
│       └── Cargo.toml          # Rust dependencies
├── packages/                   # Shared packages
│   └── soulseek-protocol/      # Soulseek protocol implementation
├── .envrc                      # direnv configuration
├── .gitattributes              # Git attributes
├── .gitignore                  # Git ignore patterns
├── CONTRIBUTING.md             # Contribution guidelines
├── devenv.nix                  # devenv environment and tasks
├── devenv.yaml                 # devenv inputs
├── LICENSE                     # MIT License
└── README.md                   # Project README
```

## Key Features

### 1. Cargo Workspace

**File**: `Cargo.toml`
- Workspace members: `apps/lcars` and `packages/soulseek-protocol`

### 2. LCARS Application (Rust + Axum + HTMX)

**Location**: `apps/lcars/`

**Technologies**:
- Rust 2021 edition
- Axum 0.7 web framework
- Tokio async runtime
- Serde for serialization
- Askama for HTML templates
- HTMX for dynamic frontend

**devenv Tasks** (`devenv.nix`, namespaced `lcars:*`):
- `build`: Cargo release build
- `check`: Cargo check
- `test`: Run tests
- `test-integration`: Run integration tests serially
- `fmt` / `fmt-check`: Format / format checking
- `clippy`: Linting

The `lcars` process (`devenv up`) runs the app with `cargo run`.

### 3. devenv Development Environment

**Files**: `devenv.nix`, `devenv.yaml`, `devenv.lock`

**Provided Tools**:
- Rust toolchain via `languages.rust` (rustc, cargo, rustfmt, clippy, rust-analyzer)
- Git
- pkg-config, openssl

**Integration**:
- Works with direnv via `.envrc` (`use devenv`)
- Tasks for every workspace member, plus a `ci:all` aggregate task

### 4. CI/CD

**GitHub Actions** (`.github/workflows/ci.yml`):

Single CI job using Nix and devenv:
1. Checkout code
2. Install Nix and devenv
3. Run `devenv tasks run ci:all` (build, check, test, fmt-check, clippy for every crate, plus integration tests)

## Usage

### First Time Setup

```bash
# Enter devenv shell (or `direnv allow`)
devenv shell
```

### Development

```bash
devenv up
```

### Building

```bash
devenv tasks run lcars:build
```

### Testing

```bash
# Everything CI runs
devenv tasks run ci:all

# lcars tests only
devenv tasks run lcars:test
```

### Code Quality

```bash
devenv tasks run lcars:fmt-check   # Format check
devenv tasks run lcars:clippy      # Linting
```

## Next Steps

This boilerplate provides a solid foundation. Consider:

1. **Add shared packages**: Create shared libraries in `packages/`
2. **Database integration**: Add database support to backend
3. **API client**: Create typed API client in frontend
4. **Authentication**: Implement auth flow
5. **Testing**: Add comprehensive test suites
6. **Docker**: Add Dockerfiles for deployment
7. **Documentation**: Expand API and component docs

## Resources

- [devenv Documentation](https://devenv.sh/)
- [Axum Framework](https://docs.rs/axum)
- [Next.js Documentation](https://nextjs.org/docs)
- [Bun Documentation](https://bun.sh/docs)
