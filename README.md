# S3 Static Website

S3 website with random domain name. Public to all addresses. Available over HTTP. Loosely follows Hashicorp example project, [learn-terraform-cloudflare-static-website](https://github.com/hashicorp-education/learn-terraform-cloudflare-static-website)

## Terraform

### Install

Shell environment with terraform and AWS CLI v2. Requires [Nix](https://nixos.org/) package manager

```shell
nix-shell
```

### Init

```shell
terraform init
```

### Auth

Use a method of the AWS provider to auth to AWS.

<https://registry.terraform.io/providers/hashicorp/aws/latest/docs#authentication-and-configuration>

### Plan

```shell
terraform fmt
```

```shell
terraform validate
```

```shell
terraform plan -out=tfplan
```

### Apply

```shell
terraform apply tfplan
```

### S3 Upload

Upload website

```shell
aws s3 cp website/ s3://$(terraform output -raw website_bucket_name)/ --recursive
```

### Browse

```shell
URL_METHOD="http://"
BUCKET_NAME="$(terraform output -raw bucket_endpoint)"
URL="${URL_METHOD}${BUCKET_NAME}"
curl "${URL}"
```

### Destroy

Delete contents in bucket to then be able to delete the bucket. Alternative is setting `force_destroy` on the bucket.

```shell
aws s3 rm s3://$(terraform output -raw website_bucket_name) --recursive
```

```shell
terraform plan -destroy -out=tfdestroy
```

Option 1:

```shell
terraform apply -destroy tfdestroy
```

or

Option 2:

```shell
terraform destroy
```
