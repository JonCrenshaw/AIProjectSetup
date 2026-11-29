# 0012. Recommend the Elephant-Goldfish Model for design work

- Status: Accepted
- Date: 2026-11-29

## Context
Google's open-source EGM plugin covers idea, design doc and fresh-context review, works across several tools, and is actively maintained.

## Decision
Don't rebuild a design-stage workflow. Offer EGM in the setup interview for code projects with significant features, and link our ADRs and milestone docs to its design docs. Adopt its core idea, fresh-context review, in our own wrap consistency pass and ADR review.

## Consequences
- Less to build and maintain.
- Dependency on an outside project; `refresh-practices` tracks its changes.
