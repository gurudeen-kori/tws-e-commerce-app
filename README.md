# 🛍️ EasyShop - Modern E-commerce Platform

[![Next.js](https://img.shields.io/badge/Next.js-14.1.0-black?style=flat-square&logo=next.js)](https://nextjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.0.0-blue?style=flat-square&logo=typescript)](https://www.typescriptlang.org/)
[![MongoDB](https://img.shields.io/badge/MongoDB-8.1.1-green?style=flat-square&logo=mongodb)](https://www.mongodb.com/)
[![Redux](https://img.shields.io/badge/Redux-2.2.1-purple?style=flat-square&logo=redux)](https://redux.js.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

EasyShop is a modern, full-stack e-commerce platform built with Next.js 14, TypeScript, and MongoDB. It features a beautiful UI with Tailwind CSS, secure authentication, real-time cart updates, and a seamless shopping experience.

## ✨ Features

- 🎨 Modern and responsive UI with dark mode support
- 🔐 Secure JWT-based authentication
- 🛒 Real-time cart management with Redux
- 📱 Mobile-first design approach
- 🔍 Advanced product search and filtering
- 💳 Secure checkout process
- 📦 Multiple product categories
- 👤 User profiles and order history
- 🌙 Dark/Light theme support

## 🏗️ Architecture

EasyShop follows a three-tier architecture pattern:

### 1. Presentation Tier (Frontend)
- Next.js React Components
- Redux for State Management
- Tailwind CSS for Styling
- Client-side Routing
- Responsive UI Components

### 2. Application Tier (Backend)
- Next.js API Routes
- Business Logic
- Authentication & Authorization
- Request Validation
- Error Handling
- Data Processing

### 3. Data Tier (Database)
- MongoDB Database
- Mongoose ODM
- Data Models
- CRUD Operations
- Data Validation

## PreRequisites

> [!IMPORTANT]
> Before you begin setting up this project, make sure the following tools are installed and configured properly on your system:

## Setup & Initialization

### 1. Install Terraform

#### Linux & macOS

```bash
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo apt-key add -
sudo apt-add-repository "deb [arch=amd64] https://apt.releases.hashicorp.com $(lsb_release -cs) main"
sudo apt-get update && sudo apt-get install terraform
```

### Verify Installation

```bash
terraform -v
```

### Initialize Terraform

```bash
terraform init
```

### 2. Install AWS CLI

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
sudo apt install unzip
unzip awscliv2.zip
sudo ./aws/install
```

```bash
aws configure
```

> #### This will prompt you to enter:
- **AWS Access Key ID:**
- **AWS Secret Access Key:**
- **Default region name:**
- **Default output format:**

> [!NOTE]
> Make sure the IAM user you're using has the necessary permissions. You’ll need an AWS IAM Role with programmatic access enabled, along with the Access Key and Secret Key.

## Getting Started

> Follow the steps below to get your infrastructure up and running using Terraform:

1. **Clone the Repository:**

```bash
git clone https://github.com/LondheShubham153/tws-e-commerce-app.git
cd terraform
```

2. **Generate SSH Key Pair:**

```bash
ssh-keygen -f terra-key
```

3. **Private key permission:**

```bash
chmod 400 terra-key
```

4. **Initialize Terraform:**

```bash
terraform init
```

5. **Review the Execution Plan:**

```bash
terraform plan
```

6. **Apply the Configuration:**

```bash
terraform apply
```

> Confirm with `yes` when prompted.

7. **Access Your EC2 Instance:**

```bash
ssh -i terra-key ubuntu@<public-ip>
```

8. **Update your kubeconfig:**

```bash
aws configure
aws eks --region eu-west-1 update-kubeconfig --name tws-eks-cluster
```

9. **Check your cluster:**

```bash
kubectl get nodes
```

## Jenkins Setup Steps

> [!TIP]
> Check if Jenkins service is running:

```bash
sudo systemctl status jenkins
```

## Steps to Access Jenkins & Install Plugins

#### 1. **Open Jenkins in Browser:**

Use your public IP with port 8080:

**http://<public_IP>:8080**

#### 2. **Initial Admin password:**

```bash
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

#### 3. **Start Jenkins (If Not Running):**

```bash
sudo systemctl enable jenkins
sudo systemctl restart jenkins
```

#### 4. **Install Essential Plugins:**

- Navigate to **Manage Jenkins → Plugins → Available Plugins**
- Install:
  - **Docker Pipeline**
  - **Pipeline View**

#### 5. **Set Up Docker & GitHub Credentials in Jenkins (Global Credentials)**

- GitHub Credentials:
  - Go to **Jenkins → Manage Jenkins → Credentials → (Global) → Add Credentials**
  - Kind: **Username with password**
  - ID: **github-credentials**

- DockerHub Credentials:
  - Go to the same Global Credentials section.
  - Kind: **Username with password**
  - ID: **docker-hub-credentials**

> Use these IDs in your Jenkins pipeline for secure access to GitHub and DockerHub.

#### 6. Jenkins Shared Library Setup

- Go to **Jenkins → Manage Jenkins → Configure System**.
- Scroll to **Global Pipeline Libraries**.
- Add a new Shared Library:
  - **Name:** shared
  - **Default Version:** main
  - **Project Repository URL:** `https://github.com/<your-user-name>/jenkins-shared-libraries`

> Make sure the repository contains a proper directory structure, e.g. `vars/`.

#### 7. Setup Pipeline

- Create a new Pipeline Job:
  - **Name:** EasyShop
  - **Type:** Pipeline

In **General**:
- Description: EasyShop
- Check **GitHub project**
- GitHub Repo URL: `https://github.com/<your-user-name>/tws-e-commerce-app`

In **Trigger**:
- Check **GitHub hook trigger for GITScm polling**.

In **Pipeline**:
- Definition: `Pipeline script from SCM`
- SCM: `Git`
- Repository URL: `https://github.com/<your-user-name>/tws-e-commerce-app`
- Credentials: `github-credentials`
- Branch: `master`
- Script Path: `Jenkinsfile`

#### Fork Required Repos

**Fork App Repo:**
- Open the `Jenkinsfile`.
- Change the DockerHub username to yours.

**Fork Shared Library Repo:**
- Edit `vars/update_k8s_manifest.groovy`.
- Update with your DockerHub username.

**Setup Webhook**

In GitHub:
- Go to **Settings → Webhooks**.
- Add a new webhook pointing to your Jenkins URL.
- Select **GitHub hook trigger for GITScm polling** in Jenkins job.

**Trigger the Pipeline**

Click **Build Now** in Jenkins.

#### 8. CD – Continuous Deployment Setup

**Prerequisites:**

Install:
- `kubectl`
- AWS CLI

**SSH into Bastion Server**

Connect to your Bastion EC2 instance via SSH.

> This is not the node where Jenkins is running. This is the intermediate EC2 (Bastion Host) used for accessing private resources like your EKS cluster.

**8. Configure AWS CLI on Bastion Server**

```bash
aws configure
```

**9. Update Kubeconfig for EKS**

```bash
aws eks update-kubeconfig --region eu-west-1 --name tws-eks-cluster
```

- This command maps your EKS cluster with your Bastion server.
- It helps to communicate with EKS components.

**10. Argo CD Setup**

Create a Namespace for Argo CD:

```bash
kubectl create namespace argocd
```

Install Argo CD:

```bash
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

Watch pod creation:

```bash
watch kubectl get pods -n argocd
```

Check Argo CD services:

```bash
kubectl get svc -n argocd
```

Change Argo CD Server Service to NodePort:

```bash
kubectl patch svc argocd-server -n argocd -p '{"spec": {"type": "NodePort"}}'
```

### 11. Access Argo CD GUI

Check Argo CD Server port:

```bash
kubectl get svc -n argocd
```

Port-forward to access the GUI:

```bash
kubectl port-forward svc/argocd-server -n argocd <your-port>:443 --address=0.0.0.0 &
```

Replace `<your-port>` with a local port of your choice (e.g., 8080).

Now open `https://<bastion-ip>:<your-port>` in your browser.

**Get the Argo CD Admin Password:**

```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
```

Login:
- Username: `admin`
- Password: Use the decoded password from the previous command.

**Update Your Password**

- On the left panel of Argo CD GUI, click on **User Info**.
- Select **Update Password**.

### Deploy Your Application in Argo CD GUI

1. On the Argo CD homepage, click **New App**.
2. Fill in:
   - **Application Name:** Enter your desired app name.
   - **Project Name:** `default`
   - **Sync Policy:** `Automatic`
3. In the Source section:
   - **Repo URL:** Your Git repository URL.
   - **Path:** `Kubernetes` (or the actual path containing your manifests).
4. In Destination:
   - **Cluster URL:** `https://kubernetes.default.svc`
   - **Namespace:** `tws-e-commerce-app` (or your desired namespace).
5. Click **Create**.

## Nginx ingress controller

1. Create the namespace:

```bash
kubectl create namespace ingress-nginx
```

2. Add the Helm repository:

```bash
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm repo update
```

3. Install the NGINX Ingress Controller:

```bash
helm install nginx-ingress ingress-nginx/ingress-nginx \
  --namespace ingress-nginx \
  --set controller.service.type=LoadBalancer
```

4. Check pods:

```bash
kubectl get pods -n ingress-nginx
```

5. Get the LoadBalancer hostname:

```bash
kubectl get svc -n ingress-nginx
```

## Install Cert-Manager

1. Add the Jetstack Helm repository:

```bash
helm repo add jetstack https://charts.jetstack.io
helm repo update
```

2. Install Cert-Manager:

```bash
helm install cert-manager jetstack/cert-manager \
  --namespace cert-manager \
  --create-namespace \
  --version v1.12.0 \
  --set installCRDs=true
```

3. Check pods:

```bash
kubectl get pods -n cert-manager
```

4. Find the DNS name from the LoadBalancer service:

```bash
kubectl get svc nginx-ingress-ingress-nginx-controller -n ingress-nginx \
  -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

5. Create a DNS record for your domain pointing to the LoadBalancer hostname.

- Go to your GoDaddy dashboard and create a CNAME record mapping the DNS name returned by the terminal.

### HTTPS

#### 1. Update your manifests to enable HTTPS

`04-configmap.yaml`:

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: easyshop-config
  namespace: easyshop
data:
  MONGODB_URI: "mongodb://mongodb-service:27017/easyshop"
  NODE_ENV: "production"
  NEXT_PUBLIC_API_URL: "https://easyshop.letsdeployit.com/api"
  NEXTAUTH_URL: "https://easyshop.letsdeployit.com/"
  NEXTAUTH_SECRET: "<store-this-securely>"
  JWT_SECRET: "<store-this-securely>"
```

#### 2. Update your manifests to enable HTTPS

`10-ingress.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: easyshop-ingress
  namespace: easyshop
  annotations:
    nginx.ingress.kubernetes.io/proxy-body-size: "50m"
    kubernetes.io/ingress.class: "nginx"
    cert-manager.io/cluster-issuer: "letsencrypt-prod"
    nginx.ingress.kubernetes.io/ssl-redirect: "true"
spec:
  tls:
    - hosts:
        - easyshop.letsdeployit.com
      secretName: easyshop-tls
  rules:
    - host: easyshop.letsdeployit.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: easyshop-service
                port:
                  number: 80
```

#### 3. Apply your manifests

```bash
kubectl apply -f 00-cluster-issuer.yaml
kubectl apply -f 04-configmap.yaml
kubectl apply -f 10-ingress.yaml
```

#### 4. Check the status

```bash
kubectl get certificate -n easyshop
kubectl describe certificate easyshop-tls -n easyshop
kubectl logs -n cert-manager -l app=cert-manager
kubectl get challenges -n easyshop
kubectl describe challenges -n easyshop
```

## 📊 Monitoring with Prometheus & Grafana

This project uses **Prometheus and Grafana** for Kubernetes cluster and EasyShop application monitoring.

- **Prometheus:** Collects and stores metrics from Kubernetes nodes, pods, and cluster components.
- **Grafana:** Visualizes Prometheus metrics through customizable dashboards.
- **Alertmanager:** Handles monitoring alerts and notifications.
- **Node Exporter:** Collects worker-node operating system metrics.
- **Kube State Metrics:** Exposes Kubernetes resource and workload state metrics.

### 1. Deploy Prometheus and Grafana using Terraform

Create a `monitoring.tf` file inside the `terraform/` directory:

```hcl
resource "helm_release" "kube_prometheus_stack" {
  name       = "kube-prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = "monitoring"

  create_namespace = true

  wait    = true
  atomic  = true
  timeout = 600

  values = [
    yamlencode({
      grafana = {
        service = {
          type = "ClusterIP"
        }
      }

      prometheus = {
        prometheusSpec = {
          retention = "7d"
        }
      }
    })
  ]

  depends_on = [module.eks]
}
```

Run Terraform:

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

### 2. Verify Monitoring Components

```bash
kubectl get pods -n monitoring
kubectl get svc -n monitoring
```

Ensure Prometheus, Grafana, Alertmanager, Node Exporter, and Kube State Metrics pods are running.

### 3. Access Grafana Dashboard

Forward the Grafana service to your local machine:

```bash
kubectl port-forward svc/kube-prometheus-stack-grafana \
  -n monitoring 3000:80
```

Open Grafana:

`http://localhost:3000`

Get the Grafana admin password:

```bash
kubectl get secret kube-prometheus-stack-grafana \
  -n monitoring \
  -o jsonpath='{.data.admin-password}' | base64 -d
echo
```

Login:
- **Username:** `admin`
- **Password:** Use the decoded password.

### 4. Configure Prometheus as a Grafana Data Source

1. Open **Connections → Data sources** in Grafana.
2. Select **Prometheus**.
3. Set the URL:

   `http://kube-prometheus-stack-prometheus.monitoring.svc:9090`

4. Click **Save & test** and confirm the connection is successful.

### 5. Create a Custom Grafana Dashboard

1. Navigate to **Dashboards → New → New dashboard**.
2. Click **Add → Visualization**.
3. Select **Prometheus** as the data source.
4. Enter the PromQL query for the panel.
5. Choose the recommended visualization type.
6. Configure the panel title and unit.
7. Click **Apply**.
8. Save the dashboard as `EKS Cluster & EasyShop Monitoring`.

### 6. Add Monitoring Panels

Create the following panels one by one using **Add → Visualization**.

#### Panel 1: Total Running Pods

- Visualization: **Stat**
- Title: `Total Running Pods`

```promql
sum(kube_pod_status_phase{phase="Running"})
```

#### Panel 2: Total Kubernetes Nodes

- Visualization: **Stat**
- Title: `Total Nodes`

```promql
count(kube_node_info)
```

#### Panel 3: Node CPU Usage

- Visualization: **Time series**
- Title: `Node CPU Usage`
- Unit: `Percent (0-100)`

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

#### Panel 4: Node Memory Usage

- Visualization: **Time series**
- Title: `Node Memory Usage`
- Unit: `Percent (0-100)`

```promql
100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)
```

#### Panel 5: EasyShop Pod CPU Usage

- Visualization: **Time series**
- Title: `EasyShop Pod CPU Usage`
- Unit: `Cores`

```promql
sum by (pod) (
  rate(container_cpu_usage_seconds_total{
    namespace="easyshop",
    container!="",
    image!=""
  }[5m])
)
```

#### Panel 6: EasyShop Pod Memory Usage

- Visualization: **Time series**
- Title: `EasyShop Pod Memory Usage`
- Unit: `Bytes (IEC)`

```promql
sum by (pod) (
  container_memory_working_set_bytes{
    namespace="easyshop",
    container!="",
    image!=""
  }
)
```

#### Panel 7: EasyShop Pod Restarts

- Visualization: **Stat**
- Title: `EasyShop Pod Restarts`

```promql
sum(kube_pod_container_status_restarts_total{
  namespace="easyshop"
})
```

#### Panel 8: EasyShop Pending Pods

- Visualization: **Stat**
- Title: `EasyShop Pending Pods`

```promql
sum(kube_pod_status_phase{
  namespace="easyshop",
  phase="Pending"
})
```

### 7. Save and Configure the Dashboard

- Dashboard name: `EKS Cluster & EasyShop Monitoring`
- Refresh interval: `30s`
- Default time range: `Last 1 hour`
- Save the dashboard.

> **Note:** If a panel displays `No data`, verify that the corresponding metric is available in Prometheus before troubleshooting the visualization.

## Congratulations!

![EasyShop Website Screenshot](./public/Deployed.png)

Your EasyShop application is deployed with Kubernetes monitoring using Prometheus and Grafana.
