# Admin Panel

Protected admin feature for managing products (add / edit / delete), currently guarded only by role-based UI visibility.

## Changes

- [[CR-002-C1]] - server-side admin session verification on every state-changing endpoint; UI button hiding is not access control
- [[CR-002-C6]] - behavior change: unauthenticated write attempts now fail instead of succeeding

## Related notes

- [[CR-002-enforce-admin-authorization]]
- [[Product Catalog]]
