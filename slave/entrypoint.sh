#!/bin/bash
set -e

: "${JENKINS_URL:?JENKINS_URL is required}"
: "${JENKINS_SECRET:?JENKINS_SECRET is required}"
: "${JENKINS_AGENT_NAME:?JENKINS_AGENT_NAME is required}"
WORK_DIR="${JENKINS_WORK_DIR:-/home/jenkins/agent}"

mkdir -p "$WORK_DIR"

echo "Downloading agent.jar from ${JENKINS_URL}..."
curl -sSL -o agent.jar "${JENKINS_URL%/}/jnlpJars/agent.jar"

echo "Connecting agent '${JENKINS_AGENT_NAME}' to ${JENKINS_URL}..."
exec java -jar agent.jar \
  -url "${JENKINS_URL}" \
  -secret "${JENKINS_SECRET}" \
  -name "${JENKINS_AGENT_NAME}" \
  -workDir "${WORK_DIR}" \
  -noCertificateCheck