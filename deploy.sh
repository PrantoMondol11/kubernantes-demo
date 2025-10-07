set -e 
NAME="kubernates-demo-api"
USERNAME="prantomondol"
IMAGE="$USERNAME/$NAME:latest"
echo "Building Docker image..."
docker build -t $IMAGE .
echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE
echo "Applying Kubernetes configurations..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
echo "Deployment completed successfully."   
echo "getting pods..."
kubectl get pods
echo "getting services..."
kubectl get services    
echo "Fetching the main services..."
kubectl get svc $NAME-service
echo "Opening the application in the browser..."
minikube service $NAME-service
echo "Application deployed and opened in the browser successfully."