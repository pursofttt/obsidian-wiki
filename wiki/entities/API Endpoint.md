# API Endpoint

HTTP endpoints serving the product catalog — the listing route `/` and the product API `GET /api/products` implemented in app.py.

## Changes

- [[CR-001-C2]] - query params for /api/products and / with a paginated response shape
- [[CR-002-C4]] - product write endpoints (POST /product, PUT/DELETE /product/<id>, PUT/DELETE /api/products/<id>) marked Admin only

## Related notes

- [[CR-001-server-side-search-and-filtering]]
- [[Product Catalog]]
- [[Product Catalog UI]]
- [[CR-002-enforce-admin-authorization]]
- [[Admin Panel]]
