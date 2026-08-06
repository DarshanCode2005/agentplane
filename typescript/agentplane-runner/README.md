# agentplane-runner (TypeScript)

TypeScript / **LangGraph.js** runner for **[AgentPlane](https://github.com/getagentplane/agentplane)** —
the self-hosted [Agent Protocol](https://github.com/langchain-ai/agent-protocol) control plane.

Same Runner Protocol as the Python package: connect over gRPC, load graphs from
`langgraph.json`, stream events and cancels, optional Postgres checkpoints.

| | |
|---|---|
| **Install** | `npm install -g agentplane-runner` |
| **CLI** | `agentplane-runner` |
| **Site** | https://getagentplane.github.io/agentplane/ |
| **Docs** | [Runners](https://github.com/getagentplane/agentplane/blob/main/docs/runners.md) · [Quick start](https://github.com/getagentplane/agentplane/blob/main/docs/quickstart.md) |
| **License** | [BUSL-1.1](./LICENSE) |

## Quick start

You need a running control plane (`agentplane serve` / `agentplane dev`, or Docker). Then:

```bash
npm install -g agentplane-runner

agentplane-runner \
  --config path/to/langgraph.json \
  --grpc-address 127.0.0.1:50051 \
  --http-address http://127.0.0.1:2026
```

Local / from a clone (no global install):

```bash
cd typescript/agentplane-runner && npm ci && npm run build
npx agentplane-runner --config ../../examples/echo_agent_ts/langgraph.json \
  --grpc-address 127.0.0.1:50051
```

| Variable | Purpose |
|----------|---------|
| `POSTGRES_DSN` | Direct-mode LangGraph.js checkpoints + store |
| `RUNNER_TOKEN` / kind token | Authenticate to the control plane |
| `AGENTPLANE_CONCURRENCY` | Concurrent jobs per process (default `1`) |
| `OTEL_EXPORTER_OTLP_*` | Optional OpenTelemetry export |

`runner_kind` for this package: `typescript-langgraphjs`.

## What you get

- Dynamic `.ts` graph loading via `tsx` (no separate build step for agent code)
- Streaming, cancel (`WatchCancels`), interrupt / resume
- Postgres checkpointer when `POSTGRES_DSN` is set
- Thin OTel wiring under the control plane’s `traceparent`

## Related packages & artifacts

| Artifact | Where |
|----------|--------|
| Control plane binary | [GitHub Releases](https://github.com/getagentplane/agentplane/releases) |
| Control plane image | `ghcr.io/getagentplane/agentplane` |
| Python / LangGraph runner | [`agentplane-runner` on PyPI](https://pypi.org/project/agentplane-runner/) |
| Helm chart | [`deploy/helm/agentplane`](https://github.com/getagentplane/agentplane/tree/main/deploy/helm/agentplane) |

## Links

- Homepage: https://getagentplane.github.io/agentplane/
- Source: https://github.com/getagentplane/agentplane/tree/main/typescript/agentplane-runner
- Issues: https://github.com/getagentplane/agentplane/issues
- Changelog: https://github.com/getagentplane/agentplane/blob/main/CHANGELOG.md
- Limitations: https://github.com/getagentplane/agentplane/blob/main/docs/limitations.md
