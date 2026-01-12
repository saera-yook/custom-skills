# CLAUDE.md - {Project Name}

## Project Overview

{1-2 sentence description of project purpose and core functionality}

### Tech Stack
- Language: {Java 21, Kotlin, etc.}
- Framework: {Spring Boot 3.x, etc.}
- Database: {PostgreSQL, MySQL, etc.}
- Build: {Gradle, Maven}

### Key Design Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Architecture | {Hexagonal, Layered, etc.} | {rationale} |
| Aggregate Strategy | {Independent Aggregates, etc.} | {rationale} |
| State Management | {Calculate vs Store} | {rationale} |
| Concurrency Control | {Pessimistic, Optimistic} | {rationale} |

---

## Domain Model

### Aggregates

```
{Aggregate diagram or list}

Example:
Product (productId)
├── name, basePrice, category

Inventory (inventoryId)
├── productId (ref), quantity

Cart (cartId)
├── userId, expireAt
└── items: List<CartItem>

Order (orderId)
├── userId, totalAmount, orderedAt
└── items: List<OrderItem>
```

### Entity Relationships

| From | To | Relationship | Notes |
|------|-----|--------------|-------|
| Inventory | Product | N:1 | productId reference |
| CartItem | Product | N:1 | productId reference |
| OrderItem | Product | N:1 | productId reference, price snapshot |
| {add} | {add} | {add} | {add} |

---

## API Specifications

### {Feature Group 1}

#### `POST /api/{resource}`
{Brief description}

**Request**
```json
{
  "field1": "value1",
  "field2": "value2"
}
```

**Response**
```json
{
  "id": 1,
  "status": "success"
}
```

**Error Cases**
- `400`: {Invalid request condition}
- `409`: {Conflict condition}

---

## Business Rules

### {Rule Group}
1. {Rule 1 description}
2. {Rule 2 description}

### State Transitions
```
{State diagram}

Example:
[Add to Cart] → [Cart Active] → (Order within 30min) → [Order Confirmed] → [Shipping] → [Delivered]
                      ↓
                (30min exceeded)
                      ↓
                [Auto Expired]
```

---

## Code Conventions

### Naming
- Class: `PascalCase`
- Method/Variable: `camelCase`
- Constant: `UPPER_SNAKE_CASE`
- Package: `lowercase`

### Structure
- Method length: 15 lines or less
- Indentation depth: 2 or less
- Instance variables: 2 or less recommended

### Git Commit
```
<type>: <subject>

Types: feat, fix, docs, style, refactor, test, chore
```

---

## References

- {Related document links}
