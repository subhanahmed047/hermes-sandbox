# Hermes Agent Sandbox — Install from official script
FROM nikolaik/python-nodejs:python3.11-nodejs20

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl git vim nano jq ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Hermes Agent (official public installer)
RUN curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash

# Ensure Hermes is in PATH
ENV PATH="/root/.local/bin:${PATH}"

# Set working directory
WORKDIR /workspace

ENTRYPOINT ["hermes"]
CMD ["chat"]