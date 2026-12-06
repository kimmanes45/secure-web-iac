# Secure Web application with Terraform and Docker

(Updated for the CI/CD Pipeline Integration Project)

In this project, we demonstrate IaC and CI/CD by using Terraform, Docker, and GitHub Actions to deploy and verify a two container web application


## Application Build



The application has:

&#x20;- Flask application with '/' and 'health' endpoints

&#x20;- Nginx reverse proxy 

&#x20;- Custom Docker bridge network

&#x20;- Terraform-managed Docker infrastructure

&#x20;- GitHub Actions CI/CD workflow


## Request Flow

Client -> Nginx -> Flask



The host can access Nginx at: http://127.0.0.1:8080



Nginx communicates with Flask container through the Docker network.

## CI/CD Pipeline
The GitHub Actions workflow automatically runs when changes are pushed to the 'main' branch

Workflow:
1. Checks repository
2. Sets up Terraform
3. Runs 'terraform init' and 'terraform validate'
4. Creates a Terraform plan
5. Runs 'terraform apply'
6. Checks the deployed Docker containers
7. Tests the '/health' endpoint

## Deployment



Initialize Terraform:



terraform init



Validate the configuration:



terraform validate



Preview the infrastructure:


terraform plan



Deploy:


terraform apply



## Verification



Verify the containers:



docker ps



Verify the custom network:



docker network inspect secure-web-network



Test communication through Nginx:



curl.exe http://127.0.0.1:8080/health



Expected response: {"status": "healthy"}




## Cleanup



After collecting the required evidence, remove the infrastructure created by Terraform with: terraform destory

