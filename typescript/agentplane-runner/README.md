# agentplane-runner

**TypeScript / LangGraph.js runner for [AgentPlane](https://github.com/DarshanCode2005/agentplane)** — the
self-hosted [Agent Protocol](https://github.com/langchain-ai/agent-protocol) control plane.

Same Runner Protocol as the [Python runner](https://github.com/DarshanCode2005/agentplane/tree/main/python):
connect over gRPC, load graphs from `langgraph.json`, stream events and cancels,
optional Postgres checkpoints. `runner_kind`: `typescript-langgraphjs`.

| | |
|---|---|
| **Install** | `npm ci && npm run build` in this directory |
| **CLI** | `agentplane-runner` |
| **Control plane** | [GitHub Releases](https://github.com/DarshanCode2005/agentplane/releases) · `ghcr.io/darshancode2005/agentplane` |
| **Docs** | [Runners](https://github.com/DarshanCode2005/agentplane/blob/main/docs/runners.md) · [Site](https://DarshanCode2005.github.io/agentplane/) |
| **License** | [BUSL-1.1](./LICENSE) |

## Quick start

```bash
npm ci && npm run build

npx agentplane-runner \
  --config path/to/langgraph.json \
  --grpc-address 127.0.0.1:50051 \
  --http-address http://127.0.0.1:2026
```

| Variable | Purpose |
|----------|---------|
| `POSTGRES_DSN` | Direct-mode LangGraph.js checkpoints + store |
| `RUNNER_TOKEN` | Authenticate to the control plane |
| `AGENTPLANE_CONCURRENCY` | Concurrent jobs per process (default `1`) |
| `OTEL_EXPORTER_OTLP_*` | Optional OpenTelemetry export |

## Features

- Dynamic `.ts` graph loading via `tsx` (no separate build step for agent code)
- Streaming, cancel (`WatchCancels`), interrupt / resume
- Postgres checkpointer when `POSTGRES_DSN` is set
- Thin OTel under the control plane’s `traceparent`

## Links

- Homepage: https://DarshanCode2005.github.io/agentplane/
- Source: https://github.com/DarshanCode2005/agentplane/tree/main/typescript/agentplane-runner
- Python twin: https://github.com/DarshanCode2005/agentplane/tree/main/python
- Changelog: https://github.com/DarshanCode2005/agentplane/blob/main/CHANGELOG.md
- Limitations: https://github.com/DarshanCode2005/agentplane/blob/main/docs/limitations.md
