# k3s-installer

Installs K3s lightweight Kubernetes using the official install script.

## Usage

```bash
git clone https://github.com/maniakh/k3s-installer.git
cd k3s-installer/ubuntu   # or debian / centos
sudo bash install.sh
```

## Supported OS
- Ubuntu
- Debian
- CentOS

## Access

```bash
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
kubectl get nodes
```

## Uninstall

```bash
sudo bash uninstall.sh
```

## References
- https://docs.k3s.io/quick-start