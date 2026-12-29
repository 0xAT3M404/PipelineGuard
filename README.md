# 🛡️ PipelineGuard

**A Bash-based CI/CD Security Auditor for GitHub Actions workflows.**

PipelineGuard is a lightweight security auditing tool designed to inspect local Git repositories and identify potential security and configuration issues in GitHub Actions workflows.

The project aims to help developers understand and improve CI/CD pipeline security through automated checks and security reporting.

## 🎯 Project Objectives

- Discover GitHub Actions workflow files.
- Validate workflow syntax and configuration.
- Identify potentially excessive GitHub Actions token permissions.
- Detect accidentally exposed secrets.
- Generate a security audit report.

## ⚙️ Features

| Feature | Tool | Status |
|---|---|---|
| Repository selection | Bash / Git | In development |
| Workflow discovery | Bash | In development |
| Workflow validation | actionlint | In development |
| Permission auditing | Bash / yq | Planned |
| Secret detection | Gitleaks | Planned |
| Security report generation | Bash | Planned |

## 🧰 Technologies

- **Bash:** Main scripting language.
- **Git:** Repository identification and inspection.
- **actionlint:** GitHub Actions workflow linting.
- **yq:** YAML data extraction and analysis.
- **Gitleaks:** Secret detection.

## 📁 Project Structure

```text
PipelineGuard/
├── menu.sh
├── modules/
│   ├── repository.sh
│   ├── DiscoverWorkflows.sh
│   ├── validateWorkflows.sh
│   ├── CheckPermissions.sh
│   └── exposedSecrets.sh
├── reports/
├── data/
└── README.md
```

## 🚀 Getting Started

### Requirements

- Linux environment
- Bash
- Git
- actionlint
- yq
- Gitleaks

### Installation

Clone the repository:

```bash
git clone https://github.com/0xAT3M404/PipelineGuard.git
cd PipelineGuard
```

Make the main script executable:

```bash
chmod +x menu.sh
```

### Usage

Run PipelineGuard:

```bash
./menu.sh
```
## Requirements Installation

I wanted to give u a script to download the requirements but am so sorry i cant because it depends on your linux distro   

![image](./images/aqua.gif)
## Description of Operations
The interactive menu provides the following operations:

1. Select a repository.
2. Discover GitHub Actions workflows.
3. Validate workflows using actionlint.
4. Check GitHub Actions permissions.
5. Scan for exposed secrets using Gitleaks.
6. Generate a security report.

##  Security Checks

PipelineGuard focuses on several CI/CD security concerns:

- **Workflow validation:** Detect workflow configuration and syntax problems.
- **Excessive permissions:** Identify workflows that request more GitHub token permissions than necessary.
- **Secret exposure:** Detect potentially leaked credentials and sensitive information.
- **Security reporting:** Provide an overview of the audit results.

## 🗺️ Roadmap

- [ ] Complete repository selection.
- [ ] Implement workflow discovery.
- [ ] Integrate actionlint.
- [ ] Implement GitHub Actions permission auditing.
- [ ] Integrate Gitleaks.
- [ ] Implement security report generation.
- [ ] Improve error handling and test coverage.

## 📚 Project Motivation

PipelineGuard is an educational project focused on understanding CI/CD pipelines, GitHub Actions security, Bash scripting, and DevSecOps principles.
![image](./images/k-on.gif)
It is intended as a practical introduction to automated security auditing before moving toward more advanced DevSecOps infrastructure.

## ⚠️ Disclaimer

PipelineGuard is an educational security auditing project. Its findings should be reviewed before making security decisions. it can reduce the risk of misconfigurations and security issues in CI/CD pipelines but it doesnt completely eliminate them.

## 👨‍💻 Authors

## 0xAT3M404 
![image](./images/me.gif)

