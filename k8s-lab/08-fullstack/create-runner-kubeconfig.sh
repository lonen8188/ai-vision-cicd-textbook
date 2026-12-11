#!/bin/bash

# 명령 실행 중 오류가 발생하면 즉시 중단한다.
set -euo pipefail

# Runner 전용 Kubernetes 접속 설정 파일 경로
CONFIG=/home/github-runner/.kube/config

# 인증 정보가 포함되므로 관리자만 읽을 수 있도록 설정한다.
umask 077

# Kubernetes API 서버의 인증서 검증에 필요한 CA 정보
CA=$(sudo k3s kubectl config view \
  --raw --minify --flatten \
  -o jsonpath='{.clusters[0].cluster.certificate-authority-data}')

# Runner ServiceAccount의 단기 인증 토큰을 발급한다.
# 요청 유효기간은 2시간이며 실제 기간은 API 서버 정책에 따른다.
TOKEN=$(sudo k3s kubectl -n python-fullstack \
  create token github-runner --duration=2h)

# 관리자 인증 정보가 없는 Runner 전용 설정을 생성한다.
sudo install -m 600 /dev/null "$CONFIG"

sudo tee "$CONFIG" > /dev/null <<EOF
apiVersion: v1
kind: Config

clusters:
  - name: k3s
    cluster:
      server: https://127.0.0.1:6443
      certificate-authority-data: ${CA}

users:
  - name: github-runner
    user:
      token: ${TOKEN}

contexts:
  - name: python-fullstack
    context:
      cluster: k3s
      user: github-runner
      namespace: python-fullstack

current-context: python-fullstack
EOF

# Runner 계정만 설정 파일을 읽을 수 있도록 한다.
sudo chown github-runner:github-runner "$CONFIG"
sudo chmod 600 "$CONFIG"

# 셸 변수에서 인증 토큰을 제거한다.
unset TOKEN
