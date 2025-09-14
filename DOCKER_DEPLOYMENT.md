# Docker Deployment Guide

## Overview

This project uses a fully containerized microservices architecture with Docker and Docker Compose.

## Architecture

- **Frontend**: Next.js 15 application (Port 3030)
- **API Gateway**: NestJS backend (Port 3001)
- **Database**: PostgreSQL 16 (Port 5432)
- **Cache**: Redis 7 (Port 6379)
- **Reverse Proxy**: Nginx (Ports 80/443)

## Prerequisites

- Docker Engine 20.10+
- Docker Compose 2.0+
- Node.js 20+ (for local development)

## Environment Setup

1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```

2. Update the environment variables with your actual values:
   - Firebase configuration
   - Google API keys
   - Database credentials
   - JWT secrets
   - Admin emails

## Development Deployment

For development with hot reload:

```bash
# Start only database and redis
docker-compose -f docker-compose.dev.yml up postgres redis -d

# Run frontend and backend locally for hot reload
cd api-gateway
npm install
npm run start:dev

cd ../frontend
npm install
npm run dev
```

## Production Deployment

### Full Stack Deployment

```bash
# Build and start all services
docker-compose up --build -d

# Check service status
docker-compose ps

# View logs
docker-compose logs -f
```

### Individual Service Management

```bash
# Start specific services
docker-compose up postgres redis -d
docker-compose up api-gateway -d
docker-compose up frontend -d

# Scale services
docker-compose up --scale api-gateway=3 -d

# Stop services
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

## Health Checks

All services include health checks:

```bash
# Check all service health
docker-compose ps

# API Gateway health
curl http://localhost:3001/health

# Frontend health
curl http://localhost:3030

# Nginx health
curl http://localhost/health
```

## Database Management

```bash
# Run Prisma migrations
docker-compose exec api-gateway npx prisma migrate deploy

# Generate Prisma client
docker-compose exec api-gateway npx prisma generate

# Seed database
docker-compose exec api-gateway npm run seed
```

## Monitoring & Logs

```bash
# View all logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f api-gateway
docker-compose logs -f frontend
docker-compose logs -f postgres

# Monitor resource usage
docker stats
```

## SSL Configuration

For HTTPS in production:

1. Place SSL certificates in `./ssl/` directory:
   - `cert.pem` - SSL certificate
   - `key.pem` - Private key

2. Update nginx.conf with your domain name

3. Restart nginx:
   ```bash
   docker-compose restart nginx
   ```

## Backup & Restore

### Database Backup

```bash
# Create backup
docker-compose exec postgres pg_dump -U postgres what_to_eat > backup.sql

# Restore backup
docker-compose exec -T postgres psql -U postgres what_to_eat < backup.sql
```

### Volume Backup

```bash
# Backup volumes
docker run --rm -v what-to-eat-take-1_postgres_data:/data -v $(pwd):/backup alpine tar czf /backup/postgres_data.tar.gz /data
```

## Troubleshooting

### Common Issues

1. **Port conflicts**: Ensure ports 3000, 3001, 5432, 6379, 80, 443 are available
2. **Permission errors**: Check file ownership and Docker daemon permissions
3. **Build failures**: Clear Docker cache with `docker system prune -a`

### Debug Commands

```bash
# Inspect container
docker-compose exec api-gateway sh
docker-compose exec frontend sh

# Check container resources
docker stats

# View container details
docker inspect <container_name>
```

### Performance Tuning

1. **Database**: Adjust PostgreSQL settings in docker-compose.yml
2. **Redis**: Configure memory limits and eviction policies
3. **Nginx**: Tune worker processes and connections
4. **Application**: Set NODE_ENV=production and optimize build

## Security Considerations

1. **Environment Variables**: Never commit .env files
2. **Secrets Management**: Use Docker secrets for production
3. **Network Security**: Configure firewall rules
4. **SSL/TLS**: Always use HTTPS in production
5. **Updates**: Keep base images updated regularly

## Production Checklist

- [ ] Environment variables configured
- [ ] SSL certificates installed
- [ ] Database migrations applied
- [ ] Health checks passing
- [ ] Backup strategy implemented
- [ ] Monitoring configured
- [ ] Log aggregation setup
- [ ] Security hardening applied