---
name: springboot-jpa-crud-core
description: Build a Spring Boot + Spring Data JPA CRUD API with a layered structure (Entity/Repository/Service/Controller), DTO validation, error handling, and basic tests. Use for straightforward CRUD backends (non-hexagonal) or when only specific layers are requested.
---

# Spring Boot JPA CRUD Core

## Overview

Create a conventional CRUD API with JPA entities, repositories, services, controllers, and minimal tests. Supports partial builds for requested layers only.

## Workflow

### 0) Choose scope

- CRUD full: Steps 1~5
- Entity/Repository: Step 1
- Service: Step 2
- Controller: Step 3
- Error handling: Step 4
- Tests: Step 5

### 1) Define the JPA entity and repository

- Put `@Entity` in `domain/<aggregate>`.
- Use Spring Data `JpaRepository` for persistence.
- Start from templates:
  - `assets/templates/CrudEntity.java.tpl`
  - `assets/templates/CrudRepository.java.tpl`

### 2) Add application service

- Keep transactions in the service layer.
- Start from `assets/templates/CrudService.java.tpl`.

### 3) Add API layer

- Use request/response DTOs with validation annotations.
- Controllers should only handle routing and status codes.
- Start from templates:
  - `assets/templates/CrudController.java.tpl`
  - `assets/templates/RequestDto.java.tpl`
  - `assets/templates/ResponseDto.java.tpl`

### 4) Add error handling

- Add `ErrorResponse` DTO and `GlobalExceptionHandler`.
- Start from templates:
  - `assets/templates/ErrorResponse.java.tpl`
  - `assets/templates/GlobalExceptionHandler.java.tpl`

### 5) Add basic tests

- Service unit tests with Mockito.
- Controller tests with `@WebMvcTest` and `@MockBean`.
- Start from templates:
  - `assets/templates/ServiceTest.java.tpl`
  - `assets/templates/ControllerTest.java.tpl`
  - `assets/templates/DomainEntityTest.java.tpl`
- For patterns and tips, see `references/test-patterns.md`.

## Test scope

- Unit tests: service logic, request validation, and domain logic (no DB).
- Integration tests: only when repository/custom query behavior is critical.
- Testcontainers: required when integration tests touch PostgreSQL (Docker needed).

## File placement and minimal set

- Example aggregate: `User`
- Minimal files:
  - `src/main/java/{{BASE_PACKAGE_PATH}}/domain/user/User.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/domain/user/UserRepository.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/application/UserService.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/api/UserController.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/api/dto/UserCreateRequest.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/api/dto/UserCreateResponse.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/common/exception/GlobalExceptionHandler.java`
  - `src/main/java/{{BASE_PACKAGE_PATH}}/api/dto/ErrorResponse.java`
- Minimal tests:
  - `src/test/java/{{BASE_PACKAGE_PATH}}/application/UserServiceTest.java`
  - `src/test/java/{{BASE_PACKAGE_PATH}}/api/UserControllerTest.java`

## Template placeholders

- `{{BASE_PACKAGE}}` -> base Java package (e.g., `com.example`)
- `{{BASE_PACKAGE_PATH}}` -> base package path (e.g., `com/example`)
- `{{Domain}}` -> PascalCase aggregate name (e.g., `User`)
- `{{domain}}` -> camelCase aggregate name (e.g., `user`)
- `{{domain_plural}}` -> plural resource path (e.g., `users`)
- `{{table_name}}` -> snake_case table name (e.g., `users`)

## Notes

- Templates include a single `name` field; extend fields and validation as needed.
- Domain test template is available when domain logic exists.
- If hexagonal/port-adapter is requested, use the `springboot-hexagonal-jpa` skill instead.
