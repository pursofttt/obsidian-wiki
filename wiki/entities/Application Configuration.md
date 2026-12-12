# Application Configuration

Runtime configuration of the Flask application — secrets and credentials supplied through environment variables rather than values shipped in source.

## Changes

- [[CR-002-C2]] - load the Flask `secret_key` from an environment variable; no shipped default secret
- [[CR-002-C5]] - document required environment variables in .gitignore and deployment docs

## Related notes

- [[CR-002-enforce-admin-authorization]]
- [[Admin Authentication]]
