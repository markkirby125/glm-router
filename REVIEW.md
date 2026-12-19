# Review Guide (glm-router)

Block a diff when any of the following holds:
- SSRF, DNS-rebinding, or missing `Origin`/`Host` validation in `router.js`.
- Credential header leakage between Anthropic and z.ai upstreams (or logging API keys).
- Broken streaming/SSE forwarding, hop-by-hop header handling, or context-suffix (`[1m]`) stripping regressions.
- Adding external npm dependencies (must remain zero-dependency Node stdlib).

Evidence and noise rules:
- Cite `file:line` for every finding and describe the concrete failure mode.
- Skip lockfiles and syntax checks already enforced by `scripts/check.sh`.
- Cap non-blocking style nits at 5; never block on formatting alone.
