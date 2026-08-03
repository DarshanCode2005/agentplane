# Multi-stage build for the AgentPlane control plane (Go).
# Uses modernc.org/sqlite (pure Go) so CGO is not required.
# Final stage runs as a non-root user (uid 65532).

FROM golang:1.25.12-alpine AS builder
WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

ARG VERSION=dev
RUN GIT_COMMIT=$(cat .git/refs/heads/main 2>/dev/null | cut -c1-7 || echo "docker") && \
    BUILD_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ") && \
    CGO_ENABLED=0 go build \
      -ldflags "-X main.Version=${VERSION} -X main.GitCommit=${GIT_COMMIT} -X main.BuildTime=${BUILD_TIME}" \
      -o agentplane ./cmd/

FROM alpine:3.20
RUN apk add --no-cache ca-certificates wget && \
    addgroup -g 65532 -S agentplane && \
    adduser -u 65532 -S -G agentplane -H -D agentplane

COPY --from=builder /app/agentplane /usr/local/bin/agentplane
COPY --from=builder --chown=agentplane:agentplane /app/examples /app/examples

# SQLite default path when POSTGRES_DSN/MYSQL_DSN/MONGO_URI are unset --
# /tmp is world-writable so the non-root user can create the DB file
# without a separate volume. Compose stacks that use Postgres ignore this.
ENV DATABASE_PATH=/tmp/agentplane.db
WORKDIR /app

USER agentplane

EXPOSE 2026 50051
ENTRYPOINT ["agentplane"]
CMD ["serve"]
