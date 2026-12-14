#!/bin/bash
echo "Starting Minikube..."
minikube start --driver=docker
echo "Checking Kubernetes node..."
kubectl get nodes
echo "Applying ConfigMap..."
kubectl apply -f mysql-configmap.yaml
echo "Applying MySQL Deployment..."
kubectl apply -f mysql-deployment.yaml
echo "Applying Jenkins Deployment..."
kubectl apply -f jenkins-deployment.yaml
echo "Applying Nexus Deployment..."
kubectl apply -f nexus-deployment.yaml
echo "Applying Web Application Deployment..."
kubectl apply -f webapp-deployment.yaml
echo "Applying Persistent Volume..."
kubectl apply -f pv.yaml
echo "Applying Persistent Volume Claim..."
kubectl apply -f pvc.yaml
echo "Applying Service..."
kubectl apply -f service.yaml
echo "Current Deployments:"
kubectl get deployments
echo "Current Services:"
kubectl get services
echo "Current ConfigMaps:"
kubectl get configmap
echo "Current Pods:"
kubectl get pods
echo "Deployment Complete!"
