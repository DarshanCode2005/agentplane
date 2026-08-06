# agentplane-runner (Python)

Python runner for **[AgentPlane](https://github.com/getagentplane/agentplane)** — the self-hosted
[Agent Protocol](https://github.com/langchain-ai/agent-protocol) control plane.

Connects to AgentPlane over gRPC, loads agents from `langgraph.json`, executes them
(LangGraph by default; CrewAI / LlamaIndex / AutoGen / plain LangChain via
in-repo adapters), and streams events, status, and cancels back to the plane.

| | |
|---|---|
| **Install** | `pip install agentplane-runner` |
| **CLI** | `agentplane-runner` or `python -m agentplane_runner` |
| **Site** | https://getagentplane.github.io/agentplane/ |
| **Docs** | [Runners](https://github.com/getagentplane/agentplane/blob/main/docs/runners.md) · [Quick start](https://github.com/getagentplane/agentplane/blob/main/docs/quickstart.md) |
| **License** | [BUSL-1.1](https://github.com/getagentplane/agentplane/blob/main/LICENSE) |

## Quick start

You need a running control plane (`agentplane serve` / `agentplane dev`, or the
published Docker image). Then:

```bash
pip install agentplane-runner

agentplane-runner \
  --config path/to/langgraph.json \
  --grpc-address 127.0.0.1:50051 \
  --http-address http://127.0.0.1:2026
```

Common env vars (same as the TypeScript runner):

| Variable | Purpose |
|----------|---------|
| `POSTGRES_DSN` | Direct-mode LangGraph checkpoints + store (durable) |
| `RUNNER_TOKEN` / kind token | Authenticate to the control plane |
| `AGENTPLANE_CONCURRENCY` | Concurrent jobs per process (default `1`) |
| `OTEL_EXPORTER_OTLP_*` | Optional OpenTelemetry export |

## What you get

- **LangGraph** execution with streaming, cancel, and HITL interrupt/resume
- **Durable checkpoints** when `POSTGRES_DSN` is set (MemorySaver otherwise)
- **Store / vector** dual-mode against the control plane
- **OTel** `agentplane.run` + LLM/tool child spans when OTLP is configured
- Shared **generic worker** used by framework adapters in the AgentPlane repo
  (`python/adapters/*` — install those from source; not published as separate wheels yet)

## Related packages & artifacts

| Artifact | Where |
|----------|--------|
| Control plane binary | [GitHub Releases](https://github.com/getagentplane/agentplane/releases) |
| Control plane image | `ghcr.io/getagentplane/agentplane` |
| TypeScript / LangGraph.js runner | [`agentplane-runner` on npm](https://www.npmjs.com/package/agentplane-runner) |
| Helm chart | [`deploy/helm/agentplane`](https://github.com/getagentplane/agentplane/tree/main/deploy/helm/agentplane) |

## Links

- Homepage: https://getagentplane.github.io/agentplane/
- Source: https://github.com/getagentplane/agentplane/tree/main/python
- Issues: https://github.com/getagentplane/agentplane/issues
- Changelog: https://github.com/getagentplane/agentplane/blob/main/CHANGELOG.md
- Limitations (honest gaps): https://github.com/getagentplane/agentplane/blob/main/docs/limitations.md
