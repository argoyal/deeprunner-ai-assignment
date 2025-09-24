# Multi-Cloud Financial Services Platform

## Scenario

Design a secure, compliant trading platform that spans AWS and Azure for a fintech startup. The platform must handle 10,000 concurrent users, process 50,000 transactions/minute, and maintain SOC 2 compliance.

## Requirements

### Technical

- Multi-cloud architecture (AWS primary, Azure disaster recovery)
- Real-time transaction processing with <100ms latency
- Zero-trust security model
- 99.99% uptime SLA
- Auto-scaling based on demand
- Encrypted data at rest and in transit

### Compliance

- SOC 2 Type II compliance
- PCI-DSS Level 1 requirements
- GDPR data residency (EU users data in EU regions)

## Deliverables

### 1. Architecture Diagram

- High-level multi-cloud architecture
- Network topology with security zones
- Data flow diagrams

### 2. Infrastructure-as-Code

- Terraform modules for core infrastructure
- At least one cloud provider fully defined
- Security groups, VPCs, and IAM policies

### 3. Security Framework

- Zero-trust implementation plan
- Encryption strategy
- Compliance checklist with controls mapping

### 4. Cost Analysis & Documentation

- Monthly cost estimates for 3 usage scenarios
- Architecture decision rationale
- Scalability strategy

## Evaluation Criteria

| Criteria | Description |
|----------|-------------|
| **Architecture Quality** | Scalability, resilience, security-first design |
| **Code Quality** | IaC best practices, modularity, documentation |
| **Security Implementation** | Zero-trust principles, compliance coverage |
| **Business Alignment** | Cost optimization, practical trade-offs |
