# ============================================
# Stage 1: Download & prepare all tools
# ============================================
FROM debian:bookworm-slim AS downloader

RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    gnupg && \
    rm -rf /var/lib/apt/lists/*

# Download AWS CLI v2
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" && \
    unzip awscliv2.zip && \
    rm awscliv2.zip

# Download Terraform binary
RUN TERRAFORM_VERSION="1.7.5" && \
    curl -LO "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" && \
    unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip && \
    rm terraform_${TERRAFORM_VERSION}_linux_amd64.zip

# Download kubectl binary
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
    curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256" && \
    echo "$(cat kubectl.sha256) kubectl" | sha256sum --check && \
    chmod +x kubectl

# ============================================
# Stage 2: Final lean Jenkins image
# ============================================
FROM jenkins/jenkins:lts-slim

LABEL maintainer="belalmahmoud81" \
      description="Lean Jenkins with Docker, AWS CLI, Terraform, Ansible, kubectl" \
      version="2.0"

USER root

# Install only what's strictly necessary
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    unzip \
    git \
    python3-pip \
    python3-venv && \
    rm -rf /var/lib/apt/lists/*

# Install Docker CLI only (not full Docker engine)
RUN curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/debian $(lsb_release -cs) stable" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y --no-install-recommends docker-ce-cli && \
    rm -rf /var/lib/apt/lists/*

# Add jenkins user to docker group
RUN groupadd -f docker && usermod -aG docker jenkins

# Copy tools from downloader stage — no build junk carried over
COPY --from=downloader /aws /aws
COPY --from=downloader /terraform /usr/local/bin/terraform
COPY --from=downloader /kubectl /usr/local/bin/kubectl

# Install AWS CLI from copied files
RUN /aws/install && rm -rf /aws

# Install Ansible via pip in a virtual environment
RUN python3 -m venv /opt/ansible-venv && \
    /opt/ansible-venv/bin/pip install --no-cache-dir ansible && \
    ln -s /opt/ansible-venv/bin/ansible /usr/local/bin/ansible

# Verify all tools
RUN docker --version && \
    aws --version && \
    terraform --version && \
    ansible --version && \
    kubectl version --client

# Final cleanup
RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

USER jenkins