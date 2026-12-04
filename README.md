\# Secure Web application with Terraform and Docker



In this project, we demonstrate IaC by using Terraform to deploy and manage a small two-container web application.



\## Application Build



The application has:

&#x20;- Flask application with '/' and 'health' endpoints

&#x20;- Nginx reverse proxy 

&#x20;- Custom Docker bridge network

&#x20;- Bind-mounted Nginx configuration

&#x20;- Terraform-managed Docker infrastructure



\## Request Flow

Client -> Nginx -> Flask



The host can access Nginx at: http://127.0.0.1:8080



The Flask container cannot be accessed directly from the host. Instead, Ngina communicates with Flask using flask-app:5000 



\## Terraform Resources



Terraform manages:
 - Flask Docker image

&#x20;- Nginx Docker image

&#x20;- Flask container

&#x20;- Nginx container

&#x20;- Custom Docker network



\## Deployment



Initialize Terraform:



terraform init



Format configuration:


terraform fmt



Validate the configuration:



terraform validate



Preview the infrastructure:


terraform plan



Deploy:


terraform apply



\## Verification



Verify the containers:



docker ps



Verify the custom network:



docker network inspect secure-web-network



Test communication through Nginx:



curl.exe http://127.0.0.1:8080/health



Expected response: {"status": "healthy"}



After its deployed, run another plan:



terraform plan



The result should be: No changes. Your infrastructure matches the configuration.



\## Cleanup



After collecting the required evidence, remove the infrastructure created by Terraform with: terraform destory

