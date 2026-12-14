
#!/bin/bash

# Display Amazon Linux operating system information.
cat /etc/os-release

# Display the Linux kernel version.
uname -r

# Check Kubernetes nodes.
kubectl get nodes -o wide

# Check kubeadm version.
kubeadm version

# Update system packages.
sudo dnf update -y

# Disable swap immediately.
sudo swapoff -a

# Check active swap.
swapon --show

# Check swap entries in fstab.
sudo grep -n swap /etc/fstab

# Install network utilities.
sudo dnf install -y iproute-tc

# Load overlay kernel module.
sudo modprobe overlay

# Load bridge networking module.
sudo modprobe br_netfilter

# Configure kernel modules to load at startup.
sudo tee /etc/modules-load.d/k8s.conf <<EOF
overlay
br_netfilter
EOF

# Verify required kernel modules.
lsmod | grep -E 'overlay|br_netfilter'

# Configure Kubernetes networking parameters.
sudo tee /etc/sysctl.d/k8s.conf <<EOF
net.bridge.bridge-nf-call-iptables = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward = 1
EOF

# Apply kernel network settings.
sudo sysctl --system

# Verify IPv4 forwarding.
sysctl net.ipv4.ip_forward

# Verify bridge iptables setting.
sysctl net.bridge.bridge-nf-call-iptables

# Add the repository used to install containerd.io.
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# Install containerd.io.
sudo dnf install -y containerd.io

# Remove the Docker CE repository file.
sudo rm -f /etc/yum.repos.d/docker-ce.repo

# Check configured package repositories.
sudo dnf repolist

# Clean package manager cache.
sudo dnf clean all

# Install containerd.
sudo dnf install -y containerd

# Check containerd version.
containerd --version

# Check installed containerd package information.
rpm -qi containerd

# Create containerd configuration directory.
sudo mkdir -p /etc/containerd

# Generate default containerd configuration.
sudo containerd config default | sudo tee /etc/containerd/config.toml

# Enable SystemdCgroup.
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/' /etc/containerd/config.toml

# Verify SystemdCgroup configuration.
grep SystemdCgroup /etc/containerd/config.toml

# Enable and start containerd.
sudo systemctl enable --now containerd

# Check containerd service status.
sudo systemctl status containerd

# Check containerd version again.
containerd --version

# Verify SystemdCgroup configuration again.
grep SystemdCgroup /etc/containerd/config.toml

# Check whether containerd is active.
sudo systemctl is-active containerd

# Check whether containerd is enabled.
sudo systemctl is-enabled containerd

# Check the containerd CRI plugin.
sudo ctr plugins ls | grep cri

# Create Kubernetes package repository configuration.
sudo tee /etc/yum.repos.d/kubernetes.repo <<EOF
[kubernetes]
name=Kubernetes
baseurl=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/
enabled=1
gpgcheck=1
gpgkey=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/repodata/repomd.xml.key
exclude=kubelet kubeadm kubectl cri-tools kubernetes-cni
EOF

# Set SELinux to permissive mode temporarily.
sudo setenforce 0

# Configure SELinux permissive mode after reboot.
sudo sed -i 's/^SELINUX=enforcing$/SELINUX=permissive/' /etc/selinux/config

# Check SELinux status.
getenforce

# List available kubelet package versions.
sudo dnf --showduplicates list kubelet --disableexcludes=kubernetes

# Install kubelet and kubeadm version 1.36.7.
sudo dnf install -y kubelet-1.36.7 kubeadm-1.36.7 --disableexcludes=kubernetes

# Enable and start kubelet.
sudo systemctl enable --now kubelet

# Check kubeadm version.
kubeadm version

# Check kubelet version.
kubelet --version

# Check kubelet service status.
sudo systemctl status kubelet

# Check whether kubelet is enabled.
sudo systemctl is-enabled kubelet

# Join the worker to the Kubernetes master.
# Generate a fresh join command on the master before using this.
sudo kubeadm join MASTER_PRIVATE_IP:6443 --token TOKEN --discovery-token-ca-cert-hash sha256:HASH

# Test connectivity to the master API server.
nc -vz -w 5 172.31.41.225 6443

# Install the nmap-ncat package for the nc command.
sudo dnf install -y nmap-ncat
