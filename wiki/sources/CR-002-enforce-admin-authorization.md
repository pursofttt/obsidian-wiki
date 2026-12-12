# CR-002-enforce-admin-authorization

Change request CR-002 (Proposed, Critical/Security priority) to require server-side admin authorization for all product create/update/delete operations, replacing UI-only protection.

## Document metadata
- ID: CR-002 — Title: "Require server-side admin authentication for all create/update/delete operations"
- Status: Proposed — Priority: Critical (Security)
- Author: Requirements Analyst — Date: 2026-12-13
- Affected sections: Features > 2. Admin Panel; Admin Authentication; API Endpoints; Acceptance Criteria

## 1. Rationale
- Requirements describe the Admin Panel as (Protected) with "Role-based UI (admin buttons only visible when logged in)" — this protection is UI-only.
- In app.py the write routes `POST /product`, `PUT /product/<id>`, `DELETE /product/<id>` and their `/api/...` equivalents are not gated by `is_admin()`.
- Any anonymous visitor can create, modify, or delete products by calling the endpoints directly.
- `app.secret_key` is the hardcoded placeholder `'your-secret-key-change-this'`.
- Admin credentials are stored in plaintext in source.

## 2. Current requirement
- Admin login with username/password authentication; Add / Edit / Delete products; Role-based UI (admin buttons only visible when logged in).
- There is no requirement mandating server-side enforcement of authorization.

## 3. Proposed change
- New requirement (Admin Panel — Security):
  - Every state-changing endpoint (POST, PUT, DELETE, for both HTML and JSON routes) shall verify an authenticated admin session server-side.
  - Unauthenticated callers shall get 401 Unauthorized, or unauthenticated HTML requests shall redirect to `/login`.
  - Hiding admin buttons in the UI is a usability feature and shall not be considered an access control.
- Secret handling:
  - The application shall load the Flask `secret_key` from an environment variable and shall not ship a default secret.
- Credential storage:
  - Admin credentials shall not be stored as plaintext constants in source; passwords shall be stored hashed (e.g. `werkzeug.security`).
- API change: mark as Admin-only:

  | Method | Endpoint | Access |
  | --- | --- | --- |
  | POST | /product | Admin only |
  | PUT / DELETE | /product/<id> | Admin only |
  | PUT / DELETE | /api/products/<id> | Admin only |

## 4. Impact
- app.py: add an auth decorator (e.g. `@admin_required`) to all mutating routes.
- app.py: read `SECRET_KEY`, `ADMIN_USERNAME`, `ADMIN_PASSWORD_HASH` from environment.
- .gitignore / deployment docs: document required environment variables.
- Behavior change: unauthenticated write attempts now fail instead of succeeding.

## 5. Acceptance criteria (added)
1. `POST /product` without an admin session returns 401 (or redirects to `/login`).
2. `PUT`/`DELETE` on `/product/<id>` and `/api/products/<id>` return 401 for anonymous callers.
3. Authenticated admin can still create/edit/delete successfully.
4. App fails to start (or logs a clear error) when `SECRET_KEY` is not set.
5. No plaintext password appears in source control.

## 6. Traceability (Minor)
- Feature: Admin Panel (Protected)
- Endpoints: `POST /product`, `PUT`/`DELETE /product/<id>`, `PUT`/`DELETE /api/products/<id>`

## Extracted changes
- **CR-002-C1** [New Feature | Backend] every state-changing endpoint (POST/PUT/DELETE, HTML and JSON) must verify an authenticated admin session server-side and return 401, or redirect unauthenticated HTML requests to /login; UI button hiding is not access control - Category: Admin Panel
- **CR-002-C2** [Constraint | Config] Flask secret_key is loaded from an environment variable and no default secret is shipped - Category: Application Configuration
- **CR-002-C3** [Constraint | Backend] admin credentials are not stored as plaintext constants; passwords are hashed (e.g. werkzeug.security) and read from the environment - Category: Admin Authentication
- **CR-002-C4** [Modification | API] write endpoints POST /product, PUT/DELETE /product/<id> and PUT/DELETE /api/products/<id> are marked Admin-only - Category: API Endpoint
- **CR-002-C5** [New Feature | Docs] .gitignore and deployment docs document the required environment variables (SECRET_KEY, ADMIN_USERNAME, ADMIN_PASSWORD_HASH) - Category: Application Configuration
- **CR-002-C6** [Modification | Backend] behavior change: unauthenticated write attempts now fail instead of succeeding - Category: Admin Panel

## Related notes

- [[Admin Panel]]
- [[Application Configuration]]
- [[Admin Authentication]]
- [[API Endpoint]]
