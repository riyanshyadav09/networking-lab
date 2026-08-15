# Private Lab Boundaries

- Docker's gateway is bound to `127.0.0.1:8080`, so it is reachable only from this computer.
- Docker API services have no public ports other than that loopback test endpoint.
- Kubernetes Services use `ClusterIP`; they are only reachable inside the Kubernetes cluster unless you deliberately run `kubectl port-forward`.
- Keep Docker Desktop's remote API disabled and do not add router port-forwarding rules.
- Use your own Windows account and lock the device. Other Windows administrators can access local Docker resources, so do not treat this lab as a boundary against administrators on the same computer.
- Test only systems, images, and applications you own or have explicit written authorization to assess.
