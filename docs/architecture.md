# System Architecture

## Overview
DevOps Simulator follows a microservices architecture designed for high availability and scalability.

## Components

### 1. Application Server
- **Technology**: Node.js + Express
- **Port**: 8080 (production), 3000 (development)
- **Scaling**: Horizontal auto-scaling enabled (production), Manual (development)
- **Development Features**: Hot reload, Chrome DevTools debugger on port 9229

### 2. Database Layer
- **Database**: PostgreSQL 14
- **Configuration**: Master-slave replication (production), Single instance (development)
- **Backup**: Daily automated backups (production), Manual backups (development)
- **Development Features**: Auto-seed with test data on startup

### 3. Monitoring System
- **Tool**: Prometheus + Grafana (production), Basic console logging + Prometheus (optional) for development
- **Metrics**: CPU, Memory, Disk, Network, Build time
- **Alerts**: Email notifications for critical issues (production), Console warnings (development)
- **Dashboard**: Production dashboard, In-development web dashboard

### 4. Container Orchestration
- **Production**: Kubernetes with rolling updates
- **Development**: Docker Compose (local) with volume mounts for hot reload
- **Services**: App, Database, Redis cache (development)

### 5. Authentication System
- **Production**: Enterprise-grade authentication
- **Development/Beta**: OAuth2 + JWT with providers (Google, GitHub for testing)
- **Sessions**: Redis-based session storage

## Deployment Strategy
- **Production Method**: Rolling updates with zero-downtime
- **Development Method**: Docker Compose hot reload
- **Zero-downtime**: Yes (production), Not applicable (development)
- **Rollback**: Automated on failure (production), Git checkout previous commit (development)

## Development Workflow
1. Make code changes
2. Auto-reload triggers rebuild (development)
3. Run unit tests
4. Check console logs
5. Commit when ready

## Security
- **Production**: SSL/TLS encryption, Database connection encryption, Regular security audits
- **Development**: SSL/TLS disabled for local development, Database credentials in plain text (dev only), CORS enabled for all origins, Debug endpoints exposed

## Experimental Features
⚠️ **Warning**: The following features are experimental and available in development mode:
- Multi-cloud deployment
- AI-powered log analysis
- Automatic rollback on anomaly detection
