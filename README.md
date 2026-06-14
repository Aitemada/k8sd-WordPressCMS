# Kubernetes deployments for a WordPress CMS system and an Prometheus/Grafana/Loki observability layer!

An out-of-the-box working manifests i made for quick WordPress deployment in K8s clusters with a Prometheus/Grafana/Loki observability layer. Along with bash scripts to automate the process!

## Prerequisites
* `kubectl` and `helm` installed
* A running `minikube` cluster with the Ingress addon enabled:
  ```bash
  minikube start
  minikube addons enable ingress

## How to use

The scripts are heavily focused on fixing any issue related with the system, therefore they initially try to wipe the *supposedely* installed CMS system. Just ignore any error messages that would appear at the first run of the scripts 

The `observability/` directory contains manifests for the Prometheus/Grafana instalation, based on the prometheus-comminity/kube-prometheus-stack chart, and a Loki instance. Install it using `Reinstall_Logging.sh` file.

`cms/` directory contains manifests for deploying the WordPress, MySQL and their pv/pvc, Ingress' config. Install it using `Reinst_Wordpress.sh` file.

## DB password configuration

**In order for the CMS to work, change "{YOUR BASE64 PASSWORD}" placeholder inside secret.yaml file!**  

Kubernetes Secret resources require values to be Base64 encoded. To encrypt your password and write it into the file, use the following command:
 ```bash
 sed -i "s/{YOUR BASE64 PASSWORD}/$(echo -n 'YOUR-PASSWORD-HERE' | base64)/g" secret.yaml