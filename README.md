# Docker and Jenkins Assignment

This project demonstrates usage of Docker Compose to run a PHP application
with Nginx, MySQL, and phpMyAdmin.

## Components Used
- Nginx 1.25
- PHP-FPM 7.3
- MySQL 8.0
- phpMyAdmin
- Jenkins Pipeline

## Docker Setup
Docker Compose is used to define and manage all containers.
Each service runs in the same Docker network.

## Jenkins Pipeline
The Jenkins pipeline performs the following:
1. Pulls latest code from Git
2. Builds Docker images
3. Deploys containers using Docker Compose

## Shell Scripts
- extract_ips.sh: Extracts unique IP addresses from server logs
- mysql_backup_s3.sh: Takes MySQL backup and uploads it to S3

## Notes
This setup can be executed on any Linux system with Docker, Docker Compose,
AWS CLI, and Jenkins installed.
