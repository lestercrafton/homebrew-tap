# homebrew-tap

Homebrew tap for Lester Crafton's zero-capability **Blood `0.0.25`** AI agent guardrail tools.

## Install `blood-gateway`

```sh
brew tap lestercrafton/tap
brew install blood-gateway
blood-gateway doctor
```

Includes all 8 verified Blood `0.0.25` WebAssembly engines (`blood-gateway`, `blood-scrub`, `blood-mcp-http`, `blood-meter`, `blood-cassette`, `blood-preflight`, `blood-route`, `latchscribe-policy`) with zero ambient WASI capabilities and fail-closed `SHA256SUMS` verification.
