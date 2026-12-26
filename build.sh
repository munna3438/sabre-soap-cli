#!/usr/bin/env bash
# Build static binaries for Windows, Linux, and Android/Termux.
# Requires Go with CGO_ENABLED=0 (pure Go, no cgo dependencies).
set -euo pipefail

cd "$(dirname "$0")"

echo "Running go mod tidy..."
go mod tidy

echo "Building static binaries (CGO_ENABLED=0)..."

# Windows (amd64)
GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -o sabre-monitor.exe -ldflags="-s -w" .
echo "  -> sabre-monitor.exe       (windows/amd64)"

# Linux (amd64)
GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -o sabre-monitor-linux -ldflags="-s -w" .
echo "  -> sabre-monitor-linux     (linux/amd64)"

# Android / Termux (arm64) — runs natively in Termux without /etc/resolv.conf
GOOS=android GOARCH=arm64 CGO_ENABLED=0 go build -o sabre-monitor-android -ldflags="-s -w" .
echo "  -> sabre-monitor-android   (android/arm64)"

echo ""
echo "Done! Static binaries:"
ls -lh sabre-monitor.exe sabre-monitor-linux sabre-monitor-android 2>/dev/null || true
