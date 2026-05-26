# =========================
# VARIABLES
# =========================

AWS_REGION="us-east-1"
AWS_ACCOUNT_ID="293080376541"
REPOSITORY_NAME="so_final_punto1"

IMAGE_NAME="lambda_final"
IMAGE_TAG="latest"

# URI completa de ECR
ECR_URI="293080376541.dkr.ecr.us-east-1.amazonaws.com/so_final_punto1"

# =========================
# 1. CONSTRUIR IMAGEN
# =========================

echo "Construyendo imagen Docker..."

docker build -t $IMAGE_NAME .

# =========================
# 2. ASIGNAR TAG latest
# =========================

echo "Asignando tag latest..."

docker tag $IMAGE_NAME:$IMAGE_TAG $ECR_URI:$IMAGE_TAG

# =========================
# 3. LOGIN EN AWS ECR
# =========================

echo "Autenticando en AWS ECR..."

aws ecr get-login-password --region $AWS_REGION | \
docker login --username AWS --password-stdin \
$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com


# =========================
# 5. SUBIR IMAGEN A ECR
# =========================

echo "Subiendo imagen a AWS ECR..."

docker push $ECR_URI:$IMAGE_TAG

echo "Proceso completado."