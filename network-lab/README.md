# Isolated Container Networking Lab

This lab teaches network segmentation, DNS-based service discovery, reverse proxying, Kubernetes Services, and NetworkPolicies. It is local-only: no public ports are exposed except Docker's `localhost:8080` test endpoint.

## One-time setup

1. Open Docker Desktop and accept any setup prompts. In **Settings > Kubernetes**, enable Kubernetes and choose **Apply & restart**.
2. In a new PowerShell window, confirm the tooling:

```powershell
docker version
kubectl get nodes
kind version
helm version
```

3. Sign in to Docker Hub securely. This opens Docker's login flow; use account `intruder9569` there:

```powershell
docker login
```

Never put a Docker Hub password or token in this repository.

## Docker exercises

From this folder:

```powershell
docker compose up -d
curl http://localhost:8080/healthz
curl http://localhost:8080/
docker compose exec client curl http://gateway:8080/
docker compose exec client curl --connect-timeout 3 http://api:5678/
```

The first three calls succeed. The final call should fail: `client` belongs only to `frontend`, while `api` belongs only to `backend`. `gateway` is deliberately attached to both networks and proxies traffic across the boundary.

Inspect the topology:

```powershell
docker network ls
docker network inspect network-lab_frontend
docker network inspect network-lab_backend
docker compose down
```

## Kubernetes exercises

Wait for `kubectl get nodes` to show a `Ready` node, then run:

```powershell
kubectl apply -f kubernetes/network-lab.yaml
kubectl get pods,svc -n network-lab
kubectl wait --for=condition=Available deployment/api deployment/gateway deployment/client -n network-lab --timeout=180s
kubectl port-forward service/gateway 8080:8080 -n network-lab
```

In a second terminal:

```powershell
curl http://localhost:8080/
kubectl exec deploy/gateway -n network-lab -- wget -qO- http://api:5678/
kubectl exec deploy/client -n network-lab -- curl --connect-timeout 3 http://api:5678/
```

The NetworkPolicy permits the gateway to reach the API. Its enforcement depends on the cluster's CNI; Docker Desktop's built-in Kubernetes configuration may not enforce policies. For enforcement practice, use a Kind cluster with a CNI such as Calico or Cilium.

Clean up when finished:

```powershell
kubectl delete namespace network-lab
```

## Daily practice sequence

1. Draw the Docker and Kubernetes traffic path before running it.
2. Prove DNS, connectivity, and isolation using the commands above.
3. Change one boundary: remove the gateway's backend network or deny its NetworkPolicy rule.
4. Observe the failure, explain it, then restore the working path.
