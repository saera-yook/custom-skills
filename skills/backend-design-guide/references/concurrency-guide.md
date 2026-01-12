# Concurrency Control Patterns

**Core principle**: The contention target is the 'resource', not the 'action'. Lock the Resource, not the Action result.

---

## Pattern 1: Pessimistic Lock (SELECT FOR UPDATE)

When: High conflict probability, high retry cost on failure, single DB environment

```java
// Repository
@Query("SELECT i FROM Inventory i WHERE i.productId = :productId")
@Lock(LockModeType.PESSIMISTIC_WRITE)
Optional<Inventory> findByProductIdWithLock(@Param("productId") Long productId);

// Service - Decrease stock on order
@Transactional
public Order createOrder(Long userId, List<OrderItemRequest> items) {
    for (OrderItemRequest item : items) {
        Inventory inv = inventoryRepository
            .findByProductIdWithLock(item.getProductId())
            .orElseThrow();
        
        inv.decrease(item.getQuantity());
    }
    
    return orderRepository.save(new Order(userId, items));
}
```

**Caution**: Lock only required products (`findByProductIdIn`), not all (`findAll`)

## Pattern 2: Optimistic Lock (Version)

When: Low conflict probability, reads >> writes, low retry cost

```java
@Entity
public class Inventory {
    @Version
    private Long version;
    
    private int quantity;
    
    public void decrease(int amount) {
        if (this.quantity < amount) {
            throw new InsufficientStockException();
        }
        this.quantity -= amount;
    }
}

// Service
@Transactional
public void decreaseStock(Long productId, int quantity) {
    Inventory inventory = inventoryRepository.findByProductId(productId);
    inventory.decrease(quantity);
    
    try {
        inventoryRepository.save(inventory);
    } catch (OptimisticLockException e) {
        throw new StockChangedException("Stock has changed. Please try again.");
    }
}
```

## Pattern 3: Distributed Lock (Redis)

When: Multi-server environment, DB lock insufficient, very high concurrency

```java
public void createOrder(Long productId, int quantity) {
    String lockKey = "inventory:lock:" + productId;
    RLock lock = redisson.getLock(lockKey);
    
    if (lock.tryLock(5, 10, TimeUnit.SECONDS)) {
        try {
            decreaseStockInternal(productId, quantity);
        } finally {
            lock.unlock();
        }
    } else {
        throw new LockAcquisitionException();
    }
}
```

---

## Lock Target Decision

```java
// Bad: Lock Order - can be "non-existent"
orderRepository.findByUserIdWithLock(userId);

// Bad: Lock Product - not the change target
productRepository.findByIdWithLock(productId);

// Good: Lock Inventory - always exists, actual contention target
inventoryRepository.findByProductIdWithLock(productId);
```

**Key**: Lock "what is being changed"

---

## Failure Handling

```java
// Fail Fast (recommended)
try {
    orderService.createOrder(productId, quantity);
} catch (InsufficientStockException e) {
    return Response.conflict("Insufficient stock");
}

// Retry (optional)
@Retryable(value = OptimisticLockException.class, maxAttempts = 3)
public void decreaseStock(...) { ... }
```
