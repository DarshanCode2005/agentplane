# agentplane-runner (Python)

Python runner for the [AgentPlane](https://github.com/getagentplane/agentplane) control plane.
Connects over gRPC, executes LangGraph (and adapter) agents, streams events back.

```bash
pip install agentplane-runner
agentplane-runner --config path/to/langgraph.json \
  --grpc-address 127.0.0.1:50051 \
  --http-address http://127.0.0.1:2026
```

Docs: [docs/runners.md](https://github.com/getagentplane/agentplane/blob/main/docs/runners.md) · Site: https://getagentplane.github.io/agentplane/

License: [BUSL-1.1](https://github.com/getagentplane/agentplane/blob/main/LICENSE)
