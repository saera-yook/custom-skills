# State Management: Store vs Calculate

**Core principle**: Don't store derivable values. Stored state requires synchronization, and synchronization causes bugs.

---

## Pattern 1: Timestamp-Based State

```java
// Bad: Explicit status storage
Cart {
    CartStatus status;  // ACTIVE, EXPIRED
    LocalDateTime expireAt;
}

// Good: Calculate state from timestamp
Cart {
    LocalDateTime expireAt;
    
    boolean isExpired() {
        return expireAt.isBefore(LocalDateTime.now());
    }
}

// Query: WHERE expire_at > NOW()
// No scheduler needed for state changes
```

Benefits: No state inconsistency, no scheduler needed, simpler logic

## Pattern 2: Soft Delete with Timestamp

```java
// Bad: Boolean flag
Order {
    boolean isCancelled;
}

// Good: Nullable timestamp
Order {
    LocalDateTime cancelledAt;
    
    boolean isCancelled() {
        return cancelledAt != null;
    }
}
```

Benefits: Deletion time trackable

## Pattern 3: Event Recording vs State

Store: **Past events** / Calculate: **Current state**

```java
Order {
    LocalDateTime orderedAt;    // Store - order completion time
    LocalDateTime shippedAt;    // Store - shipping start time
    LocalDateTime deliveredAt;  // Store - delivery completion time
    
    // Calculate - current state
    OrderStatus getStatus() {
        if (deliveredAt != null) return DELIVERED;
        if (shippedAt != null) return SHIPPED;
        if (orderedAt != null) return ORDERED;
        return PENDING;
    }
}
```

---

## When to Store Status

Cases where storing status is appropriate:

1. **Audit trail needed**: "Who changed this status, and when?"
2. **Business logic on state transition**: Payment status PENDING → COMPLETED (refund period calculation, etc.)
3. **Very high calculation cost**: Aggregated values requiring joins across thousands of records
