kubectl delete -f DEP_mysql.yaml
kubectl delete -f DEP_wordpress.yaml
kubectl delete -f DEP_ingress.yaml

kubectl delete -f pvc.yaml
kubectl delete -f pv.yaml


kubectl delete -f secret.yaml

kubectl get deployments
kubectl get pods
kubectl get pv,pvc

kubectl create secret generic mysql-passwd --from-literal=password='admin_gnomik'

kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml
kubectl get pv,pvc

kubectl apply -f DEP_mysql.yaml
kubectl apply -f DEP_wordpress.yaml
kubectl apply -f DEP_ingress.yaml
kubectl get deployments
kubectl get pods

minikube service ingress-nginx-controller -n ingress-nginx

#minikube addon enable ingress !!!

