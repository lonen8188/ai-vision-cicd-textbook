# Docker CLI를 가져오기 위한 첫 번째 빌드 단계
# 기본값을 지정하여 InvalidDefaultArgInFrom 경고 방지
# --build-arg로 전달한 학생별 버전이 기본값보다 우선 적용
ARG DOCKER_VERSION=29.10.1
ARG JENKINS_BASE=jenkins/jenkins:lts-jdk21

FROM docker:${DOCKER_VERSION}-cli AS docker-cli

# 기존 Jenkins 기반 이미지 사용
# 실제 빌드에서는 자동 추출한 Digest를 전달하여 버전 고정
FROM ${JENKINS_BASE}

# Kubernetes API Server와 호환되는 kubectl 버전
ARG KUBECTL_VERSION=v1.37.3

# Docker CLI 바이너리 복사
# Docker Engine은 설치하지 않음
COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker

# Docker Buildx 및 Compose 플러그인 복사
COPY --from=docker-cli /usr/local/libexec/docker/cli-plugins/ /usr/local/libexec/docker/cli-plugins/

# 프로그램 설치를 위해 일시적으로 root 사용
USER root

# CPU 아키텍처에 맞는 kubectl 다운로드
# SHA256 검증 실패 시 이미지 빌드 중단
RUN set -eu; \
    ARCH="$(dpkg --print-architecture)"; \
    URL="https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${ARCH}"; \
    curl -fsSL "${URL}/kubectl" -o /tmp/kubectl; \
    curl -fsSL "${URL}/kubectl.sha256" -o /tmp/kubectl.sha256; \
    printf '%s  /tmp/kubectl\n' "$(cat /tmp/kubectl.sha256)" \
      | sha256sum --check; \
    install -m 0755 /tmp/kubectl /usr/local/bin/kubectl; \
    rm -f /tmp/kubectl /tmp/kubectl.sha256

# Jenkins 실행 시 일반 사용자 권한으로 복귀
USER jenkins
