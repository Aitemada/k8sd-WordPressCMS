kubectl create namespace mobservatory

helm delete -n mobservatory promtaily
helm delete -n mobservatory lokinstance
helm delete -n mobservatory prom-grafana-alertmgr

helm repo update

helm install prom-grafana-alertmgr prom-community-all/kube-prometheus-stack -n mobservatory
helm install lokinstance grafana/loki -f loki-values.yaml -n mobservatory
helm install promtaily grafana/promtail -f promtail-values.yaml -n mobservatory

helm list 
helm list -n mobservatory 

kubectl get pod,svc
kubectl get pod,svc -n mobservatory

echo -e "\033[1;36mType \033[1;35m'kubectl port-forward -n mobservatory svc/prom-grafana-alertmgr 3000:80'\033[1;36m to access your Grafana web-GUI!\033[0m"
