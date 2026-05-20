# Testing Conventions

> Unit vs. integration test split, fake/mock strategy, coverage targets, and test naming. Skills and the @test-writer agent read this when generating or reviewing tests.

---

## Test pyramid

| Layer | Scope | Speed | What it tests |
|-------|-------|-------|--------------|
| Unit | Single class / function | < 1ms | Logic, calculations, validation, mapping |
| Integration | One service + real DB | < 1s | Repository queries, ORM mappings, migrations |
| Contract | Publisher / consumer schema | < 500ms | Message schema compatibility |
| End-to-end | Full system | Seconds | Critical user journeys only |

**Ratio target:** Unit 70% / Integration 25% / E2E 5%

---

## Test framework

| Concern | Choice |
|---------|--------|
| Test framework | _fill in_ |
| Assertion library | _fill in_ |
| Mocking / faking | _fill in_ |
| Integration test DB | _fill in (e.g. TestContainers, in-memory, dedicated test DB)_ |
| Coverage tool | _fill in_ |

---

## Coverage targets

| Scope | Target |
|-------|--------|
| Service layer / domain logic | ≥ 80% |
| Repository layer | ≥ 70% (integration tests count) |
| Controller / endpoint | ≥ 60% |
| Overall service | ≥ 70% |

_Adjust to match your team's policy._

---

## Fake vs. mock strategy

**Prefer fakes over mocks for repositories and external services.**

- **Fakes:** In-memory implementations of interfaces. Stateful. Fast. No mock framework needed for simple scenarios.
- **Mocks:** Use when verifying interaction behaviour (method was called with specific args). Use sparingly.
- **No mocking the ORM/database in unit tests.** Use a fake repository interface instead. Real ORM behaviour is tested in integration tests.

---

## Test naming convention

```
[MethodOrScenario]_[StateUnderTest]_[ExpectedBehaviour]
```

Examples:
- `PlaceOrder_WhenInventoryAvailable_PublishesOrderCreatedEvent`
- `ProcessPayment_WhenCardExpired_ThrowsPaymentFailedException`
- `GetOrders_WhenNoOrders_ReturnsEmptyList`

---

## Integration test setup

- Each integration test class gets its own DB state (no shared state between tests)
- Use a `TestFixture` or equivalent to start/stop dependencies once per test class
- Seed only the data the test needs — no global seed data
- Clean up after each test (or use transactions rolled back after each test)

---

## What NOT to test

- Private methods (test through public interface)
- Framework plumbing (DI container wiring, middleware configuration)
- Third-party library behaviour
- Simple getters/setters with no logic

---

## Test data builders

Use the builder pattern for test data to avoid fragile constructors in tests.

```
// Example pattern — adapt to your language
var order = new OrderBuilder()
    .WithCustomer(customerId)
    .WithLineItem(productId, qty: 2)
    .Build();
```

---

## CI requirements

- All tests must pass before merge (zero tolerance for failing tests in main)
- Tests that are flaky must be fixed immediately, not marked as skip
- Coverage report generated on every PR
- Coverage drop of more than 5% blocks merge
