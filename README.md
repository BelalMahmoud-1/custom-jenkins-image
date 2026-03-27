<div align="center">

# 🔧 Jenkins Custom Docker Image

### Production-ready Jenkins with essential DevOps tools pre-installed

![Docker Pulls](https://img.shields.io/docker/pulls/belalmahmoud81/my-jenkins-custom?style=flat-square)
![Docker Image Size](https://img.shields.io/docker/image-size/belalmahmoud81/my-jenkins-custom/latest?style=flat-square)
![MIT License](https://img.shields.io/badge/license-MIT-green?style=flat-square)
![Jenkins](https://img.shields.io/badge/Jenkins-LTS-D24939?style=flat-square&logo=jenkins&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-CLI-2496ED?style=flat-square&logo=docker&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-1.7.5-7B42BC?style=flat-square&logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Latest-EE0000?style=flat-square&logo=ansible&logoColor=white)
![AWS CLI](https://img.shields.io/badge/AWS_CLI-v2-FF9900?style=flat-square&logo=amazonaws&logoColor=white)
![kubectl](https://img.shields.io/badge/kubectl-Latest-326CE5?style=flat-square&logo=kubernetes&logoColor=white)

[Docker Hub](https://hub.docker.com/repository/docker/belalmahmoud81/my-jenkins-custom/general) •
[Quick Start](#-quick-start) •
[Tools](#-included-tools) •
[Troubleshooting](#-troubleshooting)

</div>

---


## 🧭 Overview

This repository provides a custom Docker image for Jenkins, pre-installed and verified with all essential DevOps tools. No manual setup required — pull, run, and start building pipelines immediately.


## 📋 Table of Contents

- [Overview](#-overview)
- [Included Tools](#-included-tools)
- [Quick Start](#-quick-start)
- [Build from Source](#-build-from-source)
- [Run Options](#-run-options)
- [Initial Setup](#-initial-setup)
- [Use Cases](#-use-cases)
- [Troubleshooting](#-troubleshooting)
- [Security](#-security)
- [Contributing](#-contributing)
- [Author](#-author)


```
jenkins/jenkins:lts
        │
        ├── Docker CLI        → build & push images inside pipelines
        ├── AWS CLI v2        → manage cloud resources
        ├── Terraform 1.7.5   → provision infrastructure as code
        ├── Ansible           → configuration management
        └── kubectl           → deploy to Kubernetes clusters
```

---

## 🛠️ Included Tools

| Tool | Version | Purpose |
|------|---------|---------|
| **Jenkins** | LTS | CI/CD orchestration |
| **Docker CLI** | Latest | Build & push container images |
| **AWS CLI** | v2 Latest | AWS cloud automation |
| **Terraform** | 1.7.5 | Infrastructure as Code |
| **Ansible** | Latest (pip) | Configuration management |
| **kubectl** | Latest stable | Kubernetes deployments |

---

## 🚀 Quick Start

### 1. Pull the image
```sh
docker pull belalmahmoud81/my-jenkins-custom:latest
```

### 2. Run the container
```sh
docker run -d \
  --name my-jenkins-custom \
  -p 8080:8080 \
  -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  belalmahmoud81/my-jenkins-custom:latest
```

### 3. Get the admin password
```sh
docker exec my-jenkins-custom \
  cat /var/jenkins_home/secrets/initialAdminPassword
```

### 4. Open Jenkins

Visit [http://localhost:8080](http://localhost:8080) and paste the password to complete setup.

---

## 🔨 Build from Source
```sh
# Clone the repository
git clone https://github.com/Belal2015/my-jenkins-custom.git
cd my-jenkins-custom

# Build the image
docker build -t jenkins-devops:latest .

# Run your local build
docker run -d \
  --name jenkins-devops \
  -p 8080:8080 \
  -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  jenkins-devops:latest
```

---

## ⚙️ Run Options Explained

| Flag | Purpose |
|------|---------|
| `-p 8080:8080` | Exposes Jenkins web UI |
| `-p 50000:50000` | JNLP port for build agents |
| `-v jenkins_home:/var/jenkins_home` | Persists jobs, plugins & config across restarts |
| `-v /var/run/docker.sock:/var/run/docker.sock` | Allows Jenkins to run Docker commands on the host |
| `--name` | Assigns a name for easier container management |
| `-d` | Runs container in background (detached mode) |

---

## 🔑 Initial Setup

On first run, Jenkins requires an admin password from the setup wizard:
```sh
# Retrieve the initial admin password
docker exec my-jenkins-custom \
  cat /var/jenkins_home/secrets/initialAdminPassword
```

Then follow the browser wizard to:
1. Paste the admin password
2. Install suggested plugins
3. Create your admin user
4. Start building pipelines 🎉

---

## 💡 Use Cases

- **CI/CD Pipelines** — Build, test, and deploy Dockerized applications
- **Infrastructure as Code** — Provision AWS resources with Terraform directly from Jenkins
- **Configuration Management** — Run Ansible playbooks as pipeline stages
- **Kubernetes Deployments** — Apply manifests and manage clusters with kubectl
- **AWS Automation** — Manage cloud resources using AWS CLI in pipeline steps

---

## 🔍 Troubleshooting

| Problem | Solution |
|---------|----------|
| Jenkins not starting | `docker logs my-jenkins-custom` |
| Permission denied on Docker commands | Ensure `/var/run/docker.sock` is mounted — Jenkins user is already in the Docker group |
| Lost Jenkins data after restart | Always use a named volume: `-v jenkins_home:/var/jenkins_home` |
| Tool not found in pipeline | Verify the tool path: `docker exec my-jenkins-custom which terraform` |
| Need to upgrade a tool | Rebuild from the Dockerfile with the updated version |

---

## 🔒 Security

> ⚠️ **Important:** Mounting `/var/run/docker.sock` gives the container **full control** over the host's Docker daemon — equivalent to root access on the host machine.

**Recommendations for production:**

- Use this image only in **trusted, isolated environments**
- Restrict Jenkins access with **role-based authorization plugins**
- Never expose port `8080` publicly without a **reverse proxy + TLS**
- Rotate credentials regularly and use **Jenkins Credentials Manager** for secrets
- Consider **rootless Docker** or **Podman** as a more secure alternative

---

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-improvement`
3. Commit your changes: `git commit -m 'Add some improvement'`
4. Push to the branch: `git push origin feature/my-improvement`
5. Open a Pull Request

For major changes, please open an issue first to discuss what you'd like to change.

---

## 👤 Author

<div align="center">

**Belal Mahmoud** — DevOps Engineer

[![GitHub](https://img.shields.io/badge/GitHub-Belal2015-181717?style=flat-square&logo=github)](https://github.com/Belal2015)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-belal--mahmoud--devops-0A66C2?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/belal-mahmoud-devops/)
[![Email](https://img.shields.io/badge/Email-belalmahmoud8183@gmail.com-D14836?style=flat-square&logo=gmail)](mailto:belalmahmoud8183@gmail.com)

</div>

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

⭐ If this project helped you, consider giving it a star!

</div>
<div align="center">

