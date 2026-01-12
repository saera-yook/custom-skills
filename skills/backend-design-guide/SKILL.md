---
name: backend-design-guide
description: Backend system design guidance using DDD principles, hexagonal architecture, and practical patterns. Covers design phase only (domain modeling, Aggregate boundaries, state management, concurrency control, architecture structure) - not implementation details like coding patterns or testing. Use when designing new backend services, making architectural decisions, or creating project documentation (CLAUDE.md). Triggers on questions about domain modeling, entity relationships, transaction boundaries, or system design trade-offs.
---

# Backend Design Guide

A question-driven framework for backend system design decisions.

## Design Workflow

### Phase 0: Project Context Gathering

Before starting design, gather the following information from the user:

**Required**
- Project purpose: What problem does this system solve?
- Core features: What actions can users perform?
- Tech stack: Language, framework, database preferences

**Helpful if available**
- Requirements document / task specification
- API specification (even draft)
- Business rules (discount policies, constraints, etc.)
- Non-functional requirements (performance, scalability)

If context is missing, ask:
> "설계를 시작하기 전에 몇 가지 확인이 필요해요. 요구사항 문서나 기능 목록이 있나요? 어떤 시스템을 만들려고 하시나요?"

### Phase 1: Domain Analysis

Ask these questions to understand the domain:

1. **Core Flow**: What is the main user journey? (e.g., "browse → add to cart → order → pay")
2. **Key Entities**: What nouns appear repeatedly? (e.g., Product, Cart, Order, Inventory)
3. **State Changes**: What events trigger state transitions?
4. **Business Rules**: What constraints must always be satisfied?

### Phase 2: Aggregate Boundary Design

For each entity pair, ask:

| Question | If Yes | If No |
|----------|--------|-------|
| Created together? | Consider same Aggregate | Separate Aggregates |
| Same lifecycle? | Consider same Aggregate | Separate Aggregates |
| Same transaction boundary? | Consider same Aggregate | Separate Aggregates |
| Queried/modified independently? | Separate Aggregates | Consider same Aggregate |

**Key insight**: Creation pattern ≠ Usage pattern. Entities created together may still need separate Aggregates if they're queried/modified independently.

See [references/aggregate-patterns.md](references/aggregate-patterns.md) for detailed patterns and examples.

### Phase 3: State Management Decision

For each "status" or "state" field, ask:

> "Can this value be calculated from other data at query time?"

| Answer | Strategy | Example |
|--------|----------|---------|
| Yes, always derivable | Calculate, don't store | `isExpired = expireAt < now` |
| No, records a past event | Store it | `confirmedAt` (reservation confirmed) |
| Derived but expensive | Consider caching | Seat availability count |

**Principle**: "Calculated values don't need synchronization."

See [references/state-decision.md](references/state-decision.md) for decision tree and trade-offs.

### Phase 4: Concurrency Control

Ask: "What resource are multiple users competing for?"

1. **Identify the contention point** (usually a limited resource like inventory)
2. **Choose lock target** (the resource itself, not the action)
3. **Select pattern** based on conflict probability:

| Conflict Probability | Pattern | Implementation |
|---------------------|---------|----------------|
| High (popular items) | Pessimistic Lock | `SELECT FOR UPDATE` |
| Low (rare conflicts) | Optimistic Lock | Version column + retry |
| Very High + Performance critical | Distributed Lock | Redis SETNX |

See [references/concurrency-guide.md](references/concurrency-guide.md) for implementation details.

### Phase 5: Architecture Structure

Recommended package structure (Practical Hexagonal):

```
domain/
  {aggregate}/
    {Aggregate}.java       # Entity + business logic
    {Aggregate}Repository.java  # Port (interface)
application/
  {feature}/
    {Feature}Service.java  # Use case orchestration
    {Feature}Request.java  # Input DTO
    {Feature}Response.java # Output DTO
api/
  {Feature}Controller.java
infrastructure/
  persistence/
    {Aggregate}JpaRepository.java  # Adapter
```

**Key principle**: Domain layer has no framework dependencies.

### Phase 6: Documentation

Create CLAUDE.md using the template in [assets/CLAUDE-template.md](assets/CLAUDE-template.md).

Document:
1. Project overview and tech stack
2. Key design decisions with rationale
3. Domain model and relationships
4. API specifications
5. Code conventions

## Quick Reference

### Aggregate Checklist
- [ ] Each Aggregate has single root entity
- [ ] Cross-Aggregate references use ID only
- [ ] Aggregate boundaries match transaction boundaries
- [ ] No Aggregate depends on another's internal state

### State Management Checklist
- [ ] No redundant status fields that can be calculated
- [ ] Timestamps record events, not current state
- [ ] Soft delete uses timestamp, not boolean flag

### Concurrency Checklist
- [ ] Lock target is the resource, not the action
- [ ] Lock scope is minimal (specific rows, not tables)
- [ ] Failure path is defined (retry? fail fast?)
