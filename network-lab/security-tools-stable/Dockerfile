FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bettercap \
        ca-certificates \
        curl \
        dnsutils \
        ettercap-common \
        iperf3 \
        iproute2 \
        mitmproxy \
        mtr-tiny \
        net-tools \
        nmap \
        suricata \
        tcpdump \
        traceroute \
        tshark \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

CMD ["sleep", "infinity"]
