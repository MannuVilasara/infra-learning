# Infrastructure as Code: Mission Accomplished

> **Note:** This repository is strictly a personal learning playground. It is not meant for production use, nor is it intended as a portfolio showcase.

This automated deployment is managed by Terraform and Ansible.

## Architecture & Deployment Flow

Here is a high-level view of how this webpage made it to the internet:

```mermaid
flowchart TD
    Local(Local Machine)

    subgraph Provisioning
        TF[Terraform]
    end

    subgraph Configuration
        ANS[Ansible]
    end

    subgraph Cloud Infrastructure
        DO[(DigitalOcean Droplet<br/>Ubuntu 22.04)]
        NGINX[Nginx Web Server]
        HTML[index.html]
    end

    Local -->|"1. terraform apply"| TF
    TF -->|"Provisions info"| DO

    Local -->|"2. ansible-playbook"| ANS
    ANS -->|"Installs"| NGINX
    ANS -->|"Deploys"| HTML

    DO --- NGINX
    NGINX --- HTML

    User((End User)) -->|"HTTP (Port 80)"| NGINX
```

## Under the Hood: Our Tech Stack

- **Terraform:** Declared a DigitalOcean Droplet resource (`s-1vcpu-512mb-10gb`) in the Bangalore (`blr1`) region using our API token.
- **Ansible:** Automated the software setup. We created a playbook to update apt caches, install Nginx, start the service, and finally copy over our local `static/index.html` code to the server's public html directory.
- **Mermaid:** Used for rendering the architecture diagram to visualize the infrastructure.
