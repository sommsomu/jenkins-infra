FROM eclipse-temurin:17-jdk-jammy

RUN apt-get update && apt-get install -y \
    docker.io \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -d /home/jenkins jenkins

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER jenkins
WORKDIR /home/jenkins

ENTRYPOINT ["/entrypoint.sh"]