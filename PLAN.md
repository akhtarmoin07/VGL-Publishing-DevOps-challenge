# DevOps Challenge: Moin Akhtar Choudhury's Simple Project Plan

This document explains all the changes made to move the application from a manual setup to a secure, automated system on AWS.

## 1. What We Did (Summary of Changes)

We built a strong foundation for reliable, automated deployment.

### A. Infrastructure & Security (The Big Wins)

* **Code for AWS:** We wrote the entire AWS setup using **Terraform** (Infrastructure as Code).
* **Secure Passwords:** We stopped using hardcoded passwords! We now store them in **AWS Secrets Manager**.
* **Database Protection:** The database (RDS) is hidden in a private network, and only the application containers can talk to it.
* **Auto-Scaling:** The application can automatically scale up during high traffic and scale down when it's quiet (saving money).
* **Organized Code:** We split the infrastructure code into 7 small, organized files (e.g., `secrets.tf`, `backend.tf`).

### B. Automation & Containers

* **CI/CD Pipeline:** We set up an automated workflow (`deploy.yml`) that runs every time code is merged to the main branch.
    * It automatically builds the Docker images, pushes them to AWS (ECR), and runs the deployment (Terraform).
* **Smart Containers:** We created two types of containers from the same code: a tiny, fast one for production, and a larger one with development tools for local coding.

### C. Local Development

* **Easy Local Start:** The `docker-compose.yml` file now uses the *development* container images and starts a local **MySQL database** automatically.
* **Parity:** Running locally is now much closer to the production setup, which reduces bugs.

---

## 2. Things We Assumed (Needed to Work)

The following things must be in place before the code is run for the first time:

* **Pre-Built AWS Resources:** We assumed the ECR image repositories, the S3 bucket for Terraform state, and the DynamoDB table (for locking the state) are already created.
* **Secrets Loaded:** After the first deployment, someone must manually load the final database username and password into the **AWS Secrets Manager** entry.
* **GitHub Access:** The secure connection between GitHub and AWS (using OIDC) is already set up.

---

## 3. What's Next (If We Had More Time)

These are the most important security and stability steps to take next:

* **Add HTTPS (Security First):** The site currently runs on HTTP (unencrypted). We must add an SSL certificate (ACM) and redirect all traffic to **HTTPS (port 443)** immediately.
* **Automate DB Changes:** Create a reliable way to run database updates (migrations) automatically before new application code is launched, ensuring zero downtime.
* **Test the Infrastructure:** Write automated tests (using tools like Terratest) to confirm the new infrastructure is blocking all unwanted public access and is configured correctly.

---

## 4. Important Notes (Risks, Cost, Scaling)

### Risks

* **Human Error:** For the first deployment, manually updating the database password in Secrets Manager is a critical step that could fail if not done quickly.

### Cost & Saving Money (FinOps)

* **Fargate is Cheap:** Using AWS Fargate means we only pay for the exact compute power we use, avoiding the cost of managing underlying servers.
* **Scaling Saves Money:** The auto-scaling feature automatically lowers costs during the night or low-traffic times by reducing the number of running containers.
* **High-Availability Cost:** The database is set to run in two availability zones (Multi-AZ) for maximum uptime, which costs more but is necessary for a "high traffic" platform.

### Scaling

* The application can handle high traffic because it can automatically scale from a minimum of 2 containers up to 10 containers.
* If the application gets *even bigger*, we would need to manually upgrade the size of the RDS database instance.