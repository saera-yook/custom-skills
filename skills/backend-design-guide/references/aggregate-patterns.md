# Aggregate Design Patterns

**Core principle**: When creation pattern ≠ usage pattern, follow the usage pattern.

---

## Common Patterns

### Pattern 1: Master Data (Read-Only Reference)

Characteristics:
- Created at system initialization, rarely changed afterward
- Referenced by other Aggregates
- Only R in CRUD

```java
Product {
    id
    name
    basePrice
    category
}
// Product info rarely changes, only referenced by orders/carts
```

### Pattern 2: Transaction Entity (State Machine)

Characteristics:
- Created by user actions
- Has state transitions
- Clear lifecycle

```java
Cart {
    id
    userId
    expireAt
    createdAt
}

Order {
    id
    userId
    totalAmount   // Snapshot at confirmation time
    orderedAt
}
```

### Pattern 3: Composition (Parent-Child)

Characteristics:
- Child is meaningless without parent
- Always created/deleted together
- Same transaction boundary

```java
Order {
    id
    userId
    items: List<OrderItem>  // Always with order
}

OrderItem {
    orderId
    productId   // Reference Product by ID only
    quantity
    price       // Price snapshot at order time
}
```

---

## Anti-Patterns

### Anti-Pattern 1: God Aggregate

```java
// Bad: One Aggregate contains everything
Store {
    products[]
    inventory[]
    orders[]
    reviews[]
}
// Problem: One order locks the entire Store
```

### Anti-Pattern 2: Object Reference Between Aggregates

```java
// Bad: Direct object reference
OrderItem {
    Product product;  // X
}

// Good: ID reference
OrderItem {
    Long productId;   // O
}
```

---

## Decision Flow Example

| Question | Product ↔ Inventory | Order ↔ OrderItem |
|----------|---------------------|-------------------|
| Is A meaningful without B? | Yes (query product info only) | No (order without items is meaningless) |
| Same transaction? | No (inventory changes separately) | Yes (created together) |
| Queried together? | Sometimes (only when checking stock) | Always |
| **Conclusion** | **Separate Aggregates** | **Same Aggregate** |
