# Architecture

1. Client -> API Gateway (HTTP API) -> Lambda
   - Lambda returns pre-signed S3 PUT/GET URLs.
2. Client uploads file directly to S3 using pre-signed PUT URL.
3. Lambda may write metadata to RDS (Postgres) for indexing/search.
4. EC2 AutoScaling workers (behind ALB) can poll SQS or process S3 events (e.g., video transcoding, virus scan).
5. CloudWatch captures Lambda logs and API metrics; alarms trigger on error thresholds.

## Components
- **S3**: durable object storage, versioning, lifecycle rules.
- **Lambda**: presigned URL generation REST endpoint.
- **API Gateway**: exposes Lambda as HTTP endpoint.
- **RDS (Postgres)**: metadata store.
- **EC2 + ASG + ALB**: background workers or web app hosts.
- **IAM**: least-privilege roles for Lambda and EC2.
- **CloudWatch**: logs and alarm monitoring.
