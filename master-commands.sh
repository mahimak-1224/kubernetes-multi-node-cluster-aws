

#!/bin/bash

# ------------------------------------------
# KUBERNETES MASTER NODE - COMMAND HISTORY
# Amazon Linux 2023 | Kubernetes v1.36
# Runtime: containerd | CNI: Flannel
# ------------------------------------------

# Disable swap for the current session
swapoff -a

# Check operating system details
cat /etc/os-release

# Display the private IP address
hostname -I

# Update system packages
dnf update -y

# Disable swap again
swapoff -a

# Open the fstab file to inspect swap configuration
vi /etc/fstab

# Verify swap status
swapon --show

# Install network traffic control utilities
dnf install -y iproute-tc

# Load the overlay kernel module
modprobe overlay

# Load the bridge networking kernel module
modprobe br_netfilter

# Verify overlay module
lsmod | grep overlay

# Verify br_netfilter module
lsmod | grep br_netfilter

# Open the Kubernetes modules configuration file
vi /etc/modules-load.d/k8s.conf

# Open the Kubernetes sysctl configuration file
vi /etc/sysctl.d/k8s.conf

# Apply kernel parameters
sysctl --system

# Check SELinux status
getenforce

# Set SELinux to permissive mode temporarily
setenforce 0

# Open SELinux configuration file
vi /etc/selinux/config

# Add the repository used to install containerd.io
dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# Install containerd.io
dnf install -y containerd.io

# Create the containerd configuration directory
mkdir -p /etc/containerd

# Generate the default containerd configuration
containerd config default > /etc/containerd/config.toml

# Install containerd package
dnf install -y containerd

# Create the containerd configuration directory again
mkdir -p /etc/containerd

# Generate the default containerd configuration again
containerd config default > /etc/containerd/config.toml

# Enable SystemdCgroup in containerd configuration
sed -i 's/SystemdCgroup = false/SystemdCgroup = true/' /etc/containerd/config.toml

# Enable and start containerd
systemctl enable --now containerd

# Check containerd service status
systemctl status containerd

# Create the Kubernetes repository configuration
cat <<EOF | tee /etc/yum.repos.d/kubernetes.repo
[kubernetes]
name=Kubernetes
baseurl=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/
enabled=1
gpgcheck=1
gpgkey=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/repodata/repomd.xml.key
exclude=kubelet kubeadm kubectl cri-tools kubernetes-cni
EOF

# Install kubelet, kubeadm and kubectl
dnf install -y kubelet kubeadm kubectl --disableexcludes=kubernetes

# Check kubeadm version
kubeadm version

# Check kubectl client version
kubectl version --client

# Check kubelet version
kubelet --version

# Enable and start kubelet
systemctl enable --now kubelet

# Check the master private IP address
hostname -I

# Initialize the Kubernetes master node
kubeadm init --apiserver-advertise-address=172.31.41.225 --pod-network-cidr=10.244.0.0/16

# Create the Kubernetes configuration directory
mkdir -p $HOME/.kube

# Copy the administrator configuration file
cp -i /etc/kubernetes/admin.conf $HOME/.kube/config

# Set ownership of the Kubernetes configuration file
chown $(id -u):$(id -g) $HOME/.kube/config

# Check Kubernetes nodes
kubectl get nodes

# Install Flannel network plugin
kubectl apply -f https://github.com/flannel-io/flannel/releases/latest/download/kube-flannel.yml

# Check all Kubernetes pods
kubectl get pods -A

# Check Flannel namespace pods
kubectl get pods -n kube-flannel

# Check Kubernetes nodes again
kubectl get nodes

# Check pods in the default namespace
kubectl get pods

# Check pods across all namespaces
kubectl get pods -A

# Check Kubernetes client and server versions
kubectl version

# Check kubeadm version
kubeadm version

# Display nodes with their IP addresses
kubectl get nodes -o wide

# Check all pods again
kubectl get pods -A

# Check Kubernetes nodes
kubectl get nodes

# Display kube-system pods with node details
kubectl get pods -n kube-system -o wide

# Display Flannel configuration
kubectl get cm kube-flannel-cfg -n kube-flannel -o yaml

# Check kubeadm version
kubeadm version

# Check kubelet version
kubelet --version

# Check Kubernetes versions
kubectl version

# Check node status
kubectl get nodes

# Display Flannel pods with node details
kubectl get pods -n kube-flannel -o wide

# Generate a fresh worker-node join command when needed
sudo kubeadm token create --print-join-command

# Check nodes and their IP addresses
kubectl get nodes -o wide

# Generate another worker-node join command when needed
sudo kubeadm token create --print-join-command

# Check Kubernetes nodes
kubectl get nodes

# Generate another worker-node join command when needed
sudo kubeadm token create --print-join-command

# Check nodes with their IP addresses
kubectl get nodes -o wide

# Check all pods across namespaces
kubectl get pods -A

# Create an Nginx deployment with three replicas
kubectl create deployment nginx --image=nginx:latest --replicas=3

# Check pods and their node placement
kubectl get pods -o wide

# Check deployment status
kubectl get deployments

# Verify pod placement again
kubectl get pods -o wide
