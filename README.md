# Kubernetes Multi-Node Cluster Setup on AWS EC2

## Project Overview
Implemented a Kubernetes multi-node cluster on AWS EC2 using kubeadm, with one Master node and two Worker nodes. Deployed Nginx with three replicas to verify cluster functionality.

## Technology Stack
- AWS EC2
- Amazon Linux 2023
- Kubernetes v1.36.7
- kubeadm, kubelet, kubectl
- containerd
- Flannel CNI
- Nginx

## Cluster Architecture
- 1 Master (Control Plane) node
- 2 Worker nodes
- 3 EC2 instances in AWS eu-north-1

## Implementation Steps

### 1. AWS Infrastructure
- Created three Amazon Linux 2023 EC2 instances.
- Assigned one as Master and two as Worker nodes.
- Configured security groups and connected using EC2 Instance Connect.

### 2. Kubernetes Installation
- Installed containerd on all three instances.
- Installed kubeadm, kubelet and kubectl.
- Enabled and configured required services.

### 3. Cluster Initialization
- Initialized the Master node using kubeadm.
- Configured kubectl access.
- Joined both Worker nodes using kubeadm join.

### 4. Network Configuration
- Installed Flannel as the CNI plugin.
- Verified cluster networking.

### 5. Nginx Deployment
- Created an Nginx Deployment with three replicas.
- Verified pods across both Worker nodes.

## Verification Commands

```bash
kubectl get nodes -o wide
kubectl get pods -A -o wide
kubectl get deployments -A
kubectl get services -A
kubectl get daemonsets -A
Project Results
Successfully configured a three-node Kubernetes cluster.
All nodes reached Ready state.
Flannel networking was running on all nodes.
All three Nginx replicas reached Running state. 
