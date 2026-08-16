# agentplane-runner

**Python runner for [AgentPlane](https://github.com/DarshanCode2005/agentplane)** — a self-hosted
[Agent Protocol](https://github.com/langchain-ai/agent-protocol) control plane.

This package is the process that **does the work**: it connects to a AgentPlane
control plane over gRPC, claims jobs, loads your agent from `langgraph.json`,
executes it (LangGraph by default), and streams events, heartbeats, and terminal
status back so clients see live SSE / WebSocket progress in the Admin UI.

```text
  Client / SDK ──HTTP/SSE──► AgentPlane control plane (Go)
                                    │ gRPC Runner Protocol
                                    ▼
                           agentplane-runner (this package)
                                    │
                              your LangGraph agent
```

| | |
|---|---|
| **Install** | `pip install -e python/` from this clone |
| **CLI** | `agentplane-runner` · `python -m agentplane_runner` |
| **Companion (TS)** | [`typescript/agentplane-runner`](https://github.com/DarshanCode2005/agentplane/tree/main/typescript/agentplane-runner) |
| **Control plane** | [GitHub Releases](https://github.com/DarshanCode2005/agentplane/releases) · `ghcr.io/darshancode2005/agentplane` |
| **Docs** | [Runners](https://github.com/DarshanCode2005/agentplane/blob/main/docs/runners.md) · [Quick start](https://github.com/DarshanCode2005/agentplane/blob/main/docs/quickstart.md) · [Site](https://DarshanCode2005.github.io/agentplane/) |
| **License** | [BUSL-1.1](https://github.com/DarshanCode2005/agentplane/blob/main/LICENSE) |

---

## Why a separate runner?

AgentPlane keeps the **control plane** framework-agnostic (auth, threads, runs,
queues, Admin UI). Framework-specific execution lives in a **runner** so you can
scale workers independently, mix Python and TypeScript agents on one plane, and
upgrade LangGraph without redeploying the Go binary.

---

## Install

```bash
pip install -e python/
```

Requires **Python 3.11+**. Pulls in LangGraph, gRPC, checkpoint Postgres support,
httpx, uvicorn, and OpenTelemetry exporters (see `pyproject.toml`).

---

## Quick start

**1. Control plane** (pick one):

```bash
# Docker
docker pull ghcr.io/darshancode2005/agentplane:latest
docker run --rm -p 2026:2026 -p 50051:50051 \
  -e AGENTPLANE_ALLOW_INSECURE_SERVE=1 \
  ghcr.io/darshancode2005/agentplane:latest \
  dev --config /app/examples/echo_agent/langgraph.json

# or binary from https://github.com/DarshanCode2005/agentplane/releases
```

**2. Runner** (this package):

```bash
agentplane-runner \
  --config path/to/langgraph.json \
  --grpc-address 127.0.0.1:50051 \
  --http-address http://127.0.0.1:2026
```

**3. Admin UI:** http://127.0.0.1:2026/admin/

Minimal `langgraph.json`:

```json
{
  "graphs": {
    "echo_agent": "./graph.py:graph"
  },
  "dependencies": ["."]
}
```

Examples live in the [AgentPlane repo](https://github.com/DarshanCode2005/agentplane/tree/main/examples)
(`echo_agent`, `react_agent`, `approval_agent`, …).

---

## Features

- **LangGraph** graphs with streaming chunks, cancel, and HITL interrupt/resume
- **Durable checkpoints** via `AsyncPostgresSaver` when `POSTGRES_DSN` is set;
  otherwise in-process `MemorySaver` (fine for local demos)
- **Store / vector** dual-mode against the control plane’s APIs
- **Concurrency** — `--concurrency N` / `AGENTPLANE_CONCURRENCY` for overlapping I/O-bound jobs
- **OpenTelemetry** — `agentplane.run` span under the control plane `traceparent`, plus
  thin `agentplane.llm` / `agentplane.tool` children when OTLP env is set
- **Production auth** — runner kind tokens (`RUNNER_TOKEN` / `RUNNER_TOKEN_*`)
  matching control-plane config

### Framework adapters (same repo, not separate PyPI packages yet)

CrewAI, LlamaIndex, AutoGen, and plain LangChain runners live under
`python/adapters/` in the AgentPlane source tree and share
`agentplane_runner.generic_worker`. Install those from a clone with an isolated venv
when you need them — see [docs/runners.md](https://github.com/DarshanCode2005/agentplane/blob/main/docs/runners.md).

---

## Configuration

| Flag / env | Purpose |
|------------|---------|
| `--config` | Path to `langgraph.json` |
| `--grpc-address` | Control plane gRPC (default from env / localhost) |
| `--http-address` | Control plane HTTP for store/proxy helpers |
| `--concurrency` / `AGENTPLANE_CONCURRENCY` | Max in-flight jobs (default `1`) |
| `POSTGRES_DSN` | Direct-mode checkpoints + store pool |
| `RUNNER_TOKEN` | Shared secret presented on gRPC / `/internal/*` |
| `OTEL_EXPORTER_OTLP_*` | Enable tracing export (same contract as the control plane) |
| `LOG_LEVEL` / `LOG_FORMAT` | Logging (`info`, `debug`, … · `text` / `json`) |

---

## Related artifacts

| Artifact | Install |
|----------|---------|
| Control plane binary | [GitHub Releases](https://github.com/DarshanCode2005/agentplane/releases) |
| Control plane image | `docker pull ghcr.io/darshancode2005/agentplane:latest` |
| Python runner image | `docker pull ghcr.io/darshancode2005/agentplane-runner:latest` |
| TypeScript runner | `npm ci && npm run build` in `typescript/agentplane-runner/` |
| Helm | [`deploy/helm/agentplane`](https://github.com/DarshanCode2005/agentplane/tree/main/deploy/helm/agentplane) |

---

## Links

- Homepage: https://DarshanCode2005.github.io/agentplane/
- Source: https://github.com/DarshanCode2005/agentplane/tree/main/python
- Issues: https://github.com/DarshanCode2005/agentplane/issues
- Changelog: https://github.com/DarshanCode2005/agentplane/blob/main/CHANGELOG.md
- Known limitations: https://github.com/DarshanCode2005/agentplane/blob/main/docs/limitations.md
- Security: https://github.com/DarshanCode2005/agentplane/blob/main/SECURITY.md
