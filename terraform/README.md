# rdicidr – ECS Fargate behind an ALB

Two isolated environments, `devel` and `stage`. Each has its own S3 state key,
resource-name prefix (`rdicidr-<env>-*`), tags and tfvars.

## One-time bootstrap (shared, outside Terraform)

```sh
# State bucket: versioned, encrypted, public access blocked
aws s3api create-bucket --bucket rdicidr-tfstate-<account-id> --region us-east-1
aws s3api put-bucket-versioning --bucket rdicidr-tfstate-<account-id> --versioning-configuration Status=Enabled
# Image repository (immutable tags, scan on push)
aws ecr create-repository --repository-name rdicidr --image-tag-mutability IMMUTABLE --image-scanning-configuration scanOnPush=true
```

## Build and push an image

```sh
TAG=$(git rev-parse --short HEAD)
REG=<account-id>.dkr.ecr.us-east-1.amazonaws.com
aws ecr get-login-password | docker login --username AWS --password-stdin $REG
docker build --platform linux/amd64 -t $REG/rdicidr:$TAG ..
docker push $REG/rdicidr:$TAG
```

Set `container_image` in `envs/<env>.tfvars` to that URI.

## Deploy

```sh
ENV=devel   # or stage
terraform init -reconfigure -backend-config=envs/$ENV.s3.tfbackend
terraform plan  -var-file=envs/$ENV.tfvars -out=$ENV.tfplan
terraform apply $ENV.tfplan
terraform output alb_url
```

## Tear down

```sh
terraform init -reconfigure -backend-config=envs/$ENV.s3.tfbackend
terraform destroy -var-file=envs/$ENV.tfvars
```
