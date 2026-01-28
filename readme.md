# Multi-Tier DevOps Automation

This project demonstrates a **fully automated multi-tier application** using **Vagrant**, **Docker**, and **Docker Compose**.

The project focuses on **real DevOps fundamentals** such as:
- Infrastructure as Code
- Automated VM provisioning
- Containerized multi-tier architecture
- Reverse proxy using Nginx
- Clean Git & GitHub workflow

---

## Architecture

The setup uses **two virtual machines**:

### Host VM
- Acts as a control/bastion machine
- Used for SSH access and management

### Node VM
- Runs Docker and Docker Compose
- Hosts all application services

### Application Stack (Containers)

- **Nginx** – Reverse proxy (entry point)
- **App** – Static web application
- **MariaDB** – Database service
- **RabbitMQ** – Message broker
- **Memcached** – Cache service


