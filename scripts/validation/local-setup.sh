#!/bin/bash
echo "====================================================="
echo " VERIFYING FULL STACK + DEVOPS ENVIRONMENT (LINUX)"
echo "====================================================="

check() {
  command -v "$1" >/dev/null 2>&1 || { echo "❌ $1 NOT found"; return; }
  echo "✅ $1 Installed"
}

check java
check mvn
check node
check npm
check git
check psql
check docker
check kubectl
check helm
check terraform

echo "Running Docker hello-world test..."
docker run hello-world >/dev/null 2>&1 && echo "✅ Docker Working" || echo "⚠️  Docker test failed"

echo "====================================================="
echo " VALIDATION COMPLETE"
echo "====================================================="
