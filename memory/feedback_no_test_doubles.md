---
name: No test doubles of any kind
description: User does not want mocks, stubs, or any form of test double in tests
type: feedback
---

Do not use mocks, stubs (Minitest::Mock, Object#stub, define_singleton_method fakes, etc.) in tests. Only test real behavior with real objects.

**Why:** User explicitly rejected minitest/mock and all stubbing approaches when writing tests for Porthole.

**How to apply:** Write tests that exercise real code paths only. If a class can't be tested without doubles, leave it untested or test only the parts that work without them.
