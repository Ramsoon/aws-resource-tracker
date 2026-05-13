#!/bin/bash

#####################################
# Author: Sadiq
# Date: 13th - May
# Version: v1

# This script will report the AWS resource usage

#############################
# set debug mode
set -x

# things to track
# EC2 instances
# S3 buckets
# lambda functions
# AWS IAM users

# List s3 buckets
echo "Listing S3 buckets..."
aws s3 ls > resourceTracker

# List EC2 instances
echo "Listing EC2 instances..."
aws ec2 describe-instances --query 'Reservations[*].Instances[*].{Instance:InstanceId,State:State.Name}' > resourceTracker

# List Lambda functions
echo "Listing Lambda functions..."
aws lambda list-functions > resourceTracker

# List IAM users
echo "Listing IAM users..."
aws iam list-users > resourceTracker
