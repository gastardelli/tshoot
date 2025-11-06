# Obter o security group do Elasticache
aws elasticache describe-cache-clusters \
  --cache-cluster-id seu-cluster-id \
  --show-cache-node-info

# Verificar regras do security group
aws ec2 describe-security-groups \
  --group-ids sg-xxxxxxxxx

# Testar conectividade de rede do pod
kubectl run netdebug --rm -it --image=nicolaka/netshoot -- bash
# Dentro do pod:
nc -zv seu-elasticache-endpoint.cache.amazonaws.com 6379
telnet seu-elasticache-endpoint.cache.amazonaws.com 6379