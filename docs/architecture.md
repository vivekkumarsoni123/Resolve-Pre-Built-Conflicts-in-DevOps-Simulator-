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

## Experimental Features (Behind Feature Flags)
⚠️ **Warning**: The following features are experimental and disabled by default. Enable only in testing environments:

### Experimental AI/ML Pipeline
- **Framework**: TensorFlow, PyTorch, Scikit-learn (disabled)
- **Models**: 
  - Anomaly detection (LSTM neural network) (disabled)
  - Load prediction (XGBoost) (disabled)
  - Auto-scaling optimizer (Reinforcement Learning) (disabled)
- **Status**: Commented out, not active in production

### Experimental Multi-Cloud Orchestration
- **Supported Clouds**: AWS, Azure, GCP, DigitalOcean (disabled)
- **Orchestrator**: Kubernetes with custom CRDs (disabled)
- **Load Balancing**: Global anycast with GeoDNS (disabled)
- **Status**: Commented out, not active in production

### Experimental Advanced Monitoring
- **Metrics**: Prometheus + Thanos (long-term storage) (disabled)
- **Logs**: ELK Stack + AI log analysis (disabled)
- **Status**: Commented out, not active in production

To enable experimental features, set `ENABLE_EXPERIMENTAL=true` and carefully review the code paths.
**These features are untested and should not be used in production environments.**
