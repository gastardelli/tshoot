# 1. Aplicar os recursos
kubectl apply -f redis-local.yaml

# 2. Verificar se está rodando
kubectl get pods -l app=redis-local
kubectl get svc redis-local

# 3. Testar o Redis local
kubectl run redis-test --rm -it --image=redis:7-alpine -- redis-cli -h redis-local ping

# 4. Atualizar as variáveis de ambiente da sua aplicação Java
# Edite o deployment da aplicação:
kubectl edit deployment sua-aplicacao

# Adicione/altere as envs:
# env:
# - name: SPRING_REDIS_HOST
#   value: "redis-local"
# - name: SPRING_REDIS_PORT
#   value: "6379"
# - name: SPRING_DATA_REDIS_HOST
#   value: "redis-local"
# - name: SPRING_DATA_REDIS_PORT
#   value: "6379"

# Ou use um patch:
kubectl set env deployment/sua-aplicacao \
  SPRING_REDIS_HOST=redis-local \
  SPRING_REDIS_PORT=6379 \
  SPRING_DATA_REDIS_HOST=redis-local \
  SPRING_DATA_REDIS_PORT=6379

# 5. Verificar se o deployment foi atualizado
kubectl rollout status deployment/sua-aplicacao