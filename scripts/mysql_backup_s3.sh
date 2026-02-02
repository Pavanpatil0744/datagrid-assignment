#!/bin/bash

# MySQL credentials
DB_NAME="sampledb"
DB_USER="root"
DB_PASS="rootpassword"

# Backup file name
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="/tmp/mysql_backup_$DATE.sql"

# S3 bucket name
S3_BUCKET="s3://your-s3-bucket-name/mysql-backups"

# Take MySQL backup
mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_FILE

if [ $? -ne 0 ]; then
  echo "MySQL backup failed"
  exit 1
fi

# Compress backup
gzip $BACKUP_FILE

# Upload to S3
aws s3 cp ${BACKUP_FILE}.gz $S3_BUCKET/

if [ $? -eq 0 ]; then
  echo "Backup uploaded successfully to S3"
else
  echo "S3 upload failed"
fi
