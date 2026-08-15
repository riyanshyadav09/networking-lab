# Private Security Analyzer

The analyzer container is attached only to the lab's private Docker networks. It has no published ports and writes captures to `captures/` in this folder.

Start the full lab from the project root:

```powershell
.\start-security-lab.ps1 start
```

Open an authorized analysis shell:

```powershell
docker compose -f security-tools/docker-compose.yml exec analyzer sh
```

Use only lab hostnames such as `api`, `gateway`, and `client`, or systems you own and have explicit permission to assess. Do not run packet interception, credential capture, rogue AP, or denial-of-service activity against real users or networks.
