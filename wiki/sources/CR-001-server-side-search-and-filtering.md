# CR-001-server-side-search-and-filtering

Change request CR-001 (Proposed, High priority) to move product search and category filtering from a client-side convenience into the backend, adding server-side search, filtering, sorting, and pagination.

## Document metadata
- ID: CR-001 — Title: "Move product search and category filtering to the backend"
- Status: Proposed — Priority: High
- Author: Requirements Analyst — Date: 2026-12-13
- Affected sections: Features > 1. Product Catalog; API Endpoints; Acceptance Criteria

## 1. Rationale
- Requirements state users can "Search products by name, brand, or category" and "Filter products by category".
- Current implementation (app.py): listing route `/` and `GET /api/products` return the entire product list with no search or category handling.
- Filtering is only a client-side convenience over the full dataset — it does not satisfy the documented requirement and is not reusable by API consumers.

## 2. Current requirement
- Search products by name, brand, or category; filter products by category (Amplifiers, Headphones, Speakers, Turntables).
- No corresponding endpoint, query parameter, or acceptance criterion defines the server behavior.

## 3. Proposed change
- New/updated requirement (Product Catalog):
  - Catalog shall support server-side search across name, brand, and category fields (case-insensitive substring match).
  - Catalog shall support filtering by one or more category values.
  - Results shall support optional sorting by name and price (ascending/descending) and pagination.
- API change (add to the API Endpoints table):

  | Method | Endpoint | Description |
  | --- | --- | --- |
  | GET | /api/products | Now accepts query params: search, category, sort, page, per_page |
  | GET | / | Forwards the same query params to the backend before rendering |

- Example request: `GET /api/products?search=sony&category=Headphones&sort=price:desc&page=1&per_page=20`
- Response shape for the paginated list:

  ```json
  {
    "products": [ { "id": 1, "name": "...", "price": 0, "category": "...", "brand": "..." } ],
    "total": 42,
    "page": 1,
    "per_page": 20
  }
  ```

## 4. Impact
- app.py: add param parsing and filtering/sorting/pagination to `index` and `api_products`.
- static/app.js: consume filtered results instead of filtering the full list client-side.
- Backward compatible: with no query params, behavior remains "return all products".

## 5. Acceptance criteria (added)
1. `?category=Headphones` returns only Headphones products.
2. `?search=sony` returns products whose name/brand/category contains "sony" (case-insensitive).
3. `?sort=price:desc` orders results by descending price.
4. Pagination returns the requested slice plus an accurate total.
5. Existing no-param calls still return all products (no regression).

## 6. Traceability (Minor)
- Feature: Product Catalog (Public)
- Endpoints: `/`, `/api/products`

## Extracted changes
- **CR-001-C1** [New Feature | Backend] server-side search (name/brand/category, case-insensitive), multi-category filtering, name/price sorting, and pagination for the product catalog - Category: Product Catalog
- **CR-001-C2** [New Feature | API] `GET /api/products` accepts search/category/sort/page/per_page query params with a paginated response shape; `GET /` forwards the same params - Category: API Endpoint
- **CR-001-C3** [Modification | Frontend] static/app.js consumes server-filtered results instead of filtering the full list client-side - Category: Product Catalog UI

## Related notes

- [[Product Catalog]]
- [[API Endpoint]]
- [[Product Catalog UI]]
