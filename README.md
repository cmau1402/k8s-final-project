# k8s-final-project
Final project for class

# Final Kubernetes Deployment Project

Student: Cesar Babiche

## GitHub Repository

GitHub URL:
[click here](https://github.com/cmau1402/k8s-final-project)

## Project Description

This project demonstrates a complete Kubernetes deployment environment using Minikube, Docker, Jenkins, Nexus, MySQL, Persistent Volumes, Persistent Volume Claims, ConfigMaps, Services, and a Spring Boot web application.

## Files Included

- jenkins-deployment.yaml
- nexus-deployment.yaml
- mysql-deployment.yaml
- mysql-configmap.yaml
- webapp-deployment.yaml
- pv.yaml
- pvc.yaml
- service.yaml
- Jenkinsfile
- deploy.sh

## Start Minikube

minikube start --driver=docker

Verify cluster status:

kubectl get nodes

## Deploy Individual Components

MySQL Deployment:

kubectl apply -f mysql-deployment.yaml

MySQL ConfigMap:

kubectl apply -f mysql-configmap.yaml

Jenkins Deployment:

kubectl apply -f jenkins-deployment.yaml

Nexus Deployment:

kubectl apply -f nexus-deployment.yaml

Persistent Volume:

kubectl apply -f pv.yaml

Persistent Volume Claim:

kubectl apply -f pvc.yaml

Web Application Deployment:

kubectl apply -f webapp-deployment.yaml

Service:

kubectl apply -f service.yaml

## Verification Commands

kubectl get deployments

kubectl get pods

kubectl get services

kubectl get configmap

kubectl get pv

kubectl get pvc

## Automated Deployment

Make script executable:

chmod +x deploy.sh

Run deployment:

./deploy.sh

## Spring Boot Application

Build:

mvn clean package

Run:

mvn spring-boot:run

## Jenkins Pipeline

The Jenkins pipeline performs:

1. Source code checkout
2. Maven test
3. Build and package
4. Archive JAR artifact
5. Upload artifact to Nexus

## Cleanup

kubectl delete deployment mysql

kubectl delete deployment jenkins

kubectl delete deployment nexus

kubectl delete deployment webapp

kubectl delete service webapp-service

## Author

Cesar Babiche
