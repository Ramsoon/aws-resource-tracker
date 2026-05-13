# AWS Resource Tracker

A shell script that tracks and reports AWS resource usage across your AWS account.

## Overview

This script generates reports on the following AWS resources:
- **S3 Buckets** - Lists all S3 buckets in your account
- **EC2 Instances** - Lists all EC2 instances and their states
- **Lambda Functions** - Lists all Lambda functions
- **IAM Users** - Lists all IAM users

## Prerequisites

- Bash shell
- AWS CLI installed and configured
- AWS credentials with appropriate permissions

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/ramsoon/aws-resource-tracker.git
cd aws-resource-tracker
```

### 2. Make the Script Executable

```bash
chmod +x aws_resource_tracker.sh
```

### 3. Set Up AWS Configuration

#### Option A: Using AWS CLI Interactive Setup

```bash
aws configure
```

You will be prompted to enter:
- **AWS Access Key ID**: Your access key
- **AWS Secret Access Key**: Your secret key
- **Default region name**: e.g., `us-east-1`
- **Default output format**: e.g., `json`

#### Option B: Using Environment Variables

Export your AWS credentials as environment variables:

```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="us-east-1"
```

#### Option C: Using AWS Credentials File

Create or edit `~/.aws/credentials`:

```
[default]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY
```

Create or edit `~/.aws/config`:

```
[default]
region = us-east-1
output = json
```

### 4. Verify AWS Configuration

Test your AWS setup:

```bash
aws s3 ls
```

If this command lists your S3 buckets, your AWS configuration is working correctly.

## Usage

### Run Manually

```bash
./aws_resource_tracker.sh
```

Output will be saved to the `resourceTracker` file in the same directory.

### Schedule with Cron

To run the script automatically on a schedule:

1. Open your crontab editor:

```bash
crontab -e
```

2. Add one of the following cron entries:

**Daily at 2:30 AM:**

```cron
30 2 * * * /home/sadiq/Documents/devops/projects/aws_resource_tracker.sh >> /home/sadiq/Documents/devops/projects/aws_resource_tracker.log 2>&1
```

**Every 6 hours:**

```cron
0 */6 * * * /home/sadiq/Documents/devops/projects/aws_resource_tracker.sh >> /home/sadiq/Documents/devops/projects/aws_resource_tracker.log 2>&1
```

**Every hour:**

```cron
0 * * * * /home/sadiq/Documents/devops/projects/aws_resource_tracker.sh >> /home/sadiq/Documents/devops/projects/aws_resource_tracker.log 2>&1
```

3. Save and exit (in nano: `Ctrl+X`, then `Y`, then `Enter`)

### Check Scheduled Jobs

```bash
crontab -l
```

### View Logs

```bash
tail -f aws_resource_tracker.log
```

## Cron Schedule Format

The cron schedule format is: `MM HH DD MM DW`

- **MM** = Minute (0-59)
- **HH** = Hour (0-23)
- **DD** = Day of month (1-31)
- **MM** = Month (1-12)
- **DW** = Day of week (0-6, Sunday=0)

Use `*` for "any value" in a field.

## Example Cron Schedules

| Schedule | Cron Entry |
|----------|-----------|
| Daily at 2:30 AM | `30 2 * * *` |
| Every Monday at 9:00 AM | `0 9 * * 1` |
| Every 1st of the month at 00:00 | `0 0 1 * *` |
| Every 6 hours | `0 */6 * * *` |
| Every hour | `0 * * * *` |

## Output

- **Console Output**: The script prints each operation as it runs
- **Resource Tracker File**: All AWS resource data is written to `resourceTracker`
- **Log File**: When scheduled with cron, logs are written to `aws_resource_tracker.log`

## Troubleshooting

### "command not found: aws"

AWS CLI is not installed. Install it:

```bash
# On Ubuntu/Debian
sudo apt-get install awscli

# On macOS
brew install awscli

# Or using Python
pip install awscli
```

### "Unable to locate credentials"

Your AWS credentials are not configured. Run:

```bash
aws configure
```

### Permission Denied

Make the script executable:

```bash
chmod +x aws_resource_tracker.sh
```

### Cron Job Not Running

Check the cron logs:

```bash
# On Linux
sudo journalctl -u cron

# On macOS
log stream --predicate 'process == "cron"'
```

Verify the full path to the script in the cron entry and ensure AWS credentials are available in the cron environment.

## IAM Permissions Required

Your AWS user/role needs the following permissions:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:ListAllMyBuckets",
        "ec2:DescribeInstances",
        "lambda:ListFunctions",
        "iam:ListUsers"
      ],
      "Resource": "*"
    }
  ]
}
```

## Author

Sadiq

## Version

v1

## License

MIT License

## Contributing

Feel free to fork this repository and submit pull requests for any improvements.
