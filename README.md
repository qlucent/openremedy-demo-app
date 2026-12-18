# OpenRemedy Live E2E Integration Playground

Intentionally vulnerable polyglot demo repository exercising **real end-to-end automated remediation** with **[OpenRemedy](https://github.com/qlucent/openremedy)**:

- **SCA (Python & Node.js):** `requirements.txt` & `web/package.json` + `web/package-lock.json` scanned live by **Trivy**
- **Container:** `Dockerfile` scanned live by **Trivy (`config`)** and **Checkov**
- **IaC (Terraform & Kubernetes):** `infra/main.tf` & `k8s/deployment.yaml` scanned live by **Checkov**
- **SAST (Python):** `app/loader.py` scanned live by **Semgrep** and **GitHub CodeQL**
- **Verification & Governance:** `pytest` unit tests, `openremedy.yaml`, Backstage `catalog-info.yaml`, `.github/CODEOWNERS`, live Pull Request creation, and live Slack/Jira webhook notification validation.

> **Note:** This repository contains intentional vulnerabilities solely for live E2E remediation testing. Do not deploy to production.
