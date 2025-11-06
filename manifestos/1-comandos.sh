# 1. Aplicar o pod
kubectl apply -f redis-debug-pod.yaml

# 2. Aguardar o pod estar rodando
kubectl wait --for=condition=ready pod/redis-debug --timeout=60s

# 3. Executar comandos de teste
# Teste básico de conectividade
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD ping

# Testar set/get
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD set teste "valor123"
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD get teste

# Ver informações do Redis
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD INFO

# Ver clientes conectados
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD CLIENT LIST

# Monitorar comandos em tempo real (MUITO ÚTIL!)
kubectl exec -it redis-debug -- redis-cli -h $REDIS_HOST -p $REDIS_PORT -a $REDIS_PASSWORD MONITOR