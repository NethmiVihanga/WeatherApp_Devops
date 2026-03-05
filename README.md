# Weather Dashboard

## Live Demo
**Live Site:** [https://NethmiVihanga.github.io/WeatherApp_Devops/](https://NethmiVihanga.github.io/WeatherApp_Devops/)

---

## Team Information

| Role | Name | Student ID |
|------|------|------------|
| **DevOps Engineer** | Nethmi Vihanga | ITBNM-2211-0130 |
| **Full-Stack Developer** | Ameesha Malinda | ITBIN-2211-0204 |

---

![CI Pipeline](https://github.com/NethmiVihanga/WeatherApp_Devops/workflows/CI%20Pipeline/badge.svg)
![Deploy](https://github.com/NethmiVihanga/WeatherApp_Devops/workflows/Deploy%20to%20GitHub%20Pages/badge.svg)

> **A professional weather dashboard application with real-time weather data and 5-day forecast**

---

# 🐳 Docker Setup

This application is fully containerised using Docker and Docker Compose.  
The containerised version serves the Weather Dashboard via **nginx** on port **8080**.

## Prerequisites

Before running with Docker, ensure you have the following installed:

| Tool | Version | Download |
|------|---------|----------|
| Docker Desktop | 20.10+ | https://www.docker.com/get-started |
| Docker Compose | v2.0+ | Included with Docker Desktop |

---

## Build and Run

### Option 1 — Docker Compose (Recommended)

```bash
# Clone the repository
git clone https://github.com/NethmiVihanga/WeatherApp_Devops.git
cd WeatherApp_Devops

# Build and start the container
docker compose up --build

# Open in your browser
# http://localhost:8080

# Stop the container
docker compose down
```

### Option 2 — Docker CLI

```bash
# Build the image
docker build -t weather-dashboard .

# Run the container
docker run -d -p 8080:80 --name weather-dashboard weather-dashboard

# Open in your browser
# http://localhost:8080

# Stop and remove the container
docker stop weather-dashboard
docker rm weather-dashboard
```

---

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `NODE_ENV` | `production` | Sets the application environment |

To override, edit `docker-compose.yml` or pass with `-e NODE_ENV=development` when using `docker run`.

---

## Useful Docker Commands

```bash
# Check running containers
docker ps

# View container logs
docker logs weather-dashboard

# Check image size
docker images

# Inspect health status
docker inspect --format='{{.State.Health.Status}}' weather-dashboard

# Remove all stopped containers and unused images
docker system prune
```

---

## Docker Architecture

| Stage | Base Image | Purpose |
|-------|-----------|---------|
| **Stage 1 — Builder** | `node:18-alpine` | Install dependencies & validate build |
| **Stage 2 — Production** | `nginx:alpine` | Serve static files (lightweight) |

- The final image contains **only nginx and the static files** — no Node.js, no npm, no dev tools.
- Containers run as a **non-root user** (`appuser`) for security.
- A **health check** polls `http://localhost:80` every 30 seconds.
- The service is mapped to **port 8080** on your host machine.

---

## Docker Troubleshooting

| Problem | Solution |
|---------|----------|
| Port 8080 already in use | Change `"8080:80"` to `"8181:80"` in `docker-compose.yml` |
| Container exits immediately | Run `docker logs weather-dashboard` to view errors |
| Build fails at `npm install` | Delete `node_modules/` locally and rebuild |
| Cannot connect to Docker daemon | Ensure Docker Desktop is running |
| Health check failing | Wait 30-60 seconds after startup for nginx to initialise |

---

# Project Structure

```
WeatherApp_Devops/
├── .github/workflows/         ← GitHub Actions CI/CD
│   ├── ci.yml                 ← Build & test pipeline
│   └── static.yml             ← Deploy to GitHub Pages
├── src/                       ← Source Code (served by nginx)
│   ├── index.html
│   ├── styles/main.css
│   └── scripts/
│       ├── app.js
│       ├── ui.js
│       └── weather-api.js
├── Dockerfile                 ← Multi-stage Docker build
├── docker-compose.yml         ← Service orchestration
├── .dockerignore              ← Docker build exclusions
├── package.json               ← NPM config & scripts
└── README.md                  ← This file
```

---

# Individual Contributions

### Nethmi Vihanga — ITBNM-2211-0130 (DevOps Engineer)
- Repository setup and configuration
- GitHub Actions CI/CD pipeline implementation
- Deployment setup and management
- Branch protection rules
- Docker containerisation — Dockerfile, docker-compose.yml, .dockerignore
- Security hardening (non-root user, health checks, minimal image)

### Ameesha Malinda — ITBIN-2211-0204 (Full-Stack Developer)
- Weather API integration
- Frontend UI/UX implementation
- Data fetching and error handling
- Responsive styling and documentation
- Docker testing and validation
- README documentation for Docker setup

---

# Common Problems & Solutions

| Problem | Solution |
|---------|----------|
| `npm install` fails | Run `npm cache clean --force` then try again |
| Can't push to main | Create a feature branch first |
| Workflow failed | Check Actions tab for error message |
| Site not updating | Wait 2-3 minutes, then refresh |
| Docker build fails | Ensure Docker Desktop is running and `package.json` exists |
| Port 8080 busy | Change port in `docker-compose.yml` to e.g. `"8181:80"` |

---

# Useful Resources

- [Docker Official Documentation](https://docs.docker.com/)
- [Docker Compose Reference](https://docs.docker.com/compose/)
- [nginx Alpine Image](https://hub.docker.com/_/nginx)
- [Git Basics](https://learngitbranching.js.org/)
- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Markdown Guide](https://www.markdownguide.org/)

---

<div align="center">

## Weather Dashboard Team

**Nethmi Vihanga** & **Ameesha Malinda**

*Assignment 2 — Docker Containerisation, February 2026*

</div>
