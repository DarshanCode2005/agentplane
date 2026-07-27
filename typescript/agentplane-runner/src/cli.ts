#!/usr/bin/env node
/**
 * CLI entrypoint, mirroring the Python runner's `python -m agentplane_runner.worker`.
 *
 *   npx agentplane-runner --config langgraph.json --grpc-address localhost:50051
 */
import { runWorker } from "./worker.js";

function parseArgs(argv: string[]): Record<string, string> {
  const args: Record<string, string> = {};
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg.startsWith("--")) {
      const key = arg.slice(2);
      const value = argv[i + 1] && !argv[i + 1].startsWith("--") ? argv[++i] : "true";
      args[key] = value;
    }
  }
  return args;
}

async function main(): Promise<void> {
  const args = parseArgs(process.argv.slice(2));

  const opts = {
    configPath: args.config ?? "langgraph.json",
    grpcAddress: args["grpc-address"] ?? process.env.AGENTPLANE_GRPC_URL ?? "localhost:50051",
    httpAddress: args["http-address"] ?? process.env.AGENTPLANE_HTTP_URL ?? "http://localhost:2026",
    runnerKind: args["runner-kind"] ?? "typescript-langgraphjs",
  };

  await runWorker(opts);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
