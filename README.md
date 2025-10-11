Project Workflow Diagram

             ┌──────────────────────────┐
             │  Developer (Local Server)│
             │  • Write Code            │
             │  • Push to GitHub        │
             │  • Build Docker Image    │
             │  • Push to DockerHub     │
             └────────────┬─────────────┘
                          │
                          │ Git Push (Dev / Master)
                          ▼
              ┌──────────────────────────┐
              │        Jenkins CI/CD     │
              │  • Auto Trigger via Git  │
              │  • Build Docker Image    │
              │  • Push to DockerHub     │
              │  • Deploy to EC2         │
              └────────────┬─────────────┘
                          │
                          ▼
          ┌────────────────────────────────┐
          │      AWS EC2 (Production)      │
          │  • Pull Docker Image (Prod)    │
          │  • Run React App (Port 80)     │
          │  • Node Exporter for metrics   │
          └────────────┬───────────────────┘
                          │
                          ▼
     ┌────────────────────────────────────────────────┐
     │       Monitoring & Visualization Stack          │
     │  ┌────────────────────────┐   ┌──────────────┐ │
     │  │ Prometheus              │ ← │ Node Exporter│ │
     │  │ - Scrapes Metrics       │   │(EC2 metrics) │ │
     │  ├────────────────────────┤   ├──────────────┤ │
     │  │ Alertmanager            │ → Sends Alerts   │ │
     │  ├────────────────────────┤   ┌──────────────┐ │
     │  │ Grafana                │ ← │ Prometheus DB│ │
     │  │ - Visual Dashboards    │   │ App Metrics  │ │
     │  └────────────────────────┘   └──────────────┘ │
     └────────────────────────────────────────────────┘



<img width="2560" height="1413" alt="18" src="https://github.com/user-attachments/assets/22dcaddb-521c-4ac4-b86a-a922a0351d17" />


React Application Deployment Project

Project Overview

This project demonstrates a full DevOps pipeline for a React application:

Dev Server: Handles development, pushes to GitHub & DockerHub.

Prod Server (AWS EC2): Hosts the production React application.

CI/CD Pipeline: Automates build, push, and deployment using Jenkins.

Monitoring: Prometheus + Node Exporter + Alertmanager + Grafana monitor the application and server health.


Table of Contents

Application

Dockerization

Docker Compose

Automation Scripts

Version Control

DockerHub Setup

Jenkins CI/CD

AWS EC2 Deployment

Monitoring


1. Application

React application cloned from GitHub:

git clone https://github.com/sriram-R-krishnan/devops-build.git
cd devops-build


Production build uses npm run build and served via nginx on port 80.

2. Dockerization

Multi-stage build:

Build stage → Node builds React app.

Run stage → Nginx serves the production build.

.dockerignore avoids unnecessary files.

 Dockerfile

3. Docker Compose

Simplifies container run commands.

4. Automation Scripts

build.sh → Builds Docker image

deploy.sh → Deploys container on AWS server

Make scripts executable:

chmod +x build.sh deploy.sh

5. Version Control

Git branches:

dev → Development

main → Production

Commands on dev server:

git init
git checkout -b dev
git add .
git commit -m "Initial commit with dockerization"
git remote add origin <github-repo-url>
git push origin dev

.gitignore excludes node_modules, build folder, .env, etc.

6. DockerHub Setup

Repositories:

dev (public) → For dev builds

prod (private) → For production builds

Push commands:

# Dev repo
docker tag react-app:latest <username>/dev:latest
docker push <username>/dev:latest

# Prod repo
docker tag react-app:latest <username>/prod:latest
docker push <username>/prod:latest

7. Jenkins CI/CD

Jenkins automates:

Pulling latest code from GitHub

Building Docker image

Pushing to DockerHub

Deploying on AWS EC2

Branch rules:

dev → Push to dev repo

main → Push to prod repo

Plugins:

Git, Docker, Docker Pipeline

Pipeline stages: checkout → build → push → deploy

8. AWS EC2 Deployment

Launch t2.micro instance for production.

Install Docker & Docker Compose:

sudo yum update -y
sudo amazon-linux-extras install docker -y
sudo service docker start
sudo usermod -aG docker ec2-user


Security Groups:

Port 80 → open to all

Port 22 → restrict to your IP

Deploy app:

scp deploy.sh ec2-user@<EC2_IP>:/home/ec2-user/
ssh ec2-user@<EC2_IP>
./deploy.sh

9. Monitoring (Prod Server)

Monitoring stack ensures app and server health is continuously tracked.

Components:

Prometheus – Scrapes metrics from Node Exporter & app.

Node Exporter – Exposes server metrics.

Alertmanager – Sends notifications if app/server goes down.

Grafana – Dashboards to visualize metrics.


React App URL: http://16.144.156.232


Tools & Services Used

Version Control: Git, GitHub

Containerization: Docker, Docker Compose

Automation: Bash scripting

CI/CD: Jenkins

Cloud Hosting: AWS EC2

Monitoring: Prometheus + Node Exporter + Alertmanager + Grafana

Image Registry: DockerHub
