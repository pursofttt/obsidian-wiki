# Admin Authentication

Admin login and credential handling for the Admin Panel — username/password verification, session identity, and password storage.

## Changes

- [[CR-002-C3]] - no plaintext credentials in source; passwords stored hashed (e.g. werkzeug.security)

## Related notes

- [[CR-002-enforce-admin-authorization]]
- [[Admin Panel]]
