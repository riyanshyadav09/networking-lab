FROM private-network-lab/analyzer:local

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ettercap-text-only \
        hashcat \
        john \
        hydra \
        medusa \
        ncrack \
        ophcrack-cli \
        cewl \
        crunch \
        cupp \
        seclists \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

CMD ["sleep", "infinity"]
