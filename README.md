# AI Vision 개발자를 위한 CI/CD 실무 교육

## 1. 프로젝트 소개

AI Vision 개발자 양성을 위한 Docker, GitHub Actions,
Kubernetes, Jenkins 기반의 CI/CD 실무 교육 교재입니다.

실제 Ubuntu 서버 환경에서 애플리케이션 개발부터
컨테이너 구축, 형상 관리, 자동 빌드, 이미지 배포,
서비스 운영까지 단계별로 학습합니다.

## 2. 교육 목표

- Linux 서버 환경 및 서비스 운영 이해
- Docker 컨테이너 및 이미지 관리
- Docker Compose 기반 Fullstack 서비스 구축
- Git 및 GitHub 기반 팀 프로젝트 협업
- GitHub Actions 기반 CI/CD 파이프라인 구축
- GHCR 기반 컨테이너 이미지 관리
- Kubernetes 기반 애플리케이션 배포 및 운영
- Jenkins 기반 CI/CD 자동화

## 3. 웹교재

Chapter 01부터 Chapter 13까지 구성된 실습 중심 웹교재입니다.

[웹교재 시작하기]([docs/index.html](https://lonen8188.github.io/ai-vision-cicd-textbook/index.html))

웹교재는 HTML, CSS, JavaScript 기반으로 구성되어 있으며
다운로드 후 웹 브라우저에서 학습할 수 있습니다.

### 주요 교육 내용

- 단계별 학습 목표 및 이론 설명
- 시스템 구성도 및 네트워크 토폴로지
- 실제 서버 기반 실습 명령어
- 소스 코드 및 설정 파일 분석
- 실제 실행 결과 및 결과 분석
- 실습 화면 및 터미널 출력
- 복습 및 평가

## 4. 기술 스택

| 구분 | 기술 |
|---|---|
| 운영체제 | Ubuntu Server |
| 형상 관리 | Git, GitHub |
| 개발 도구 | VS Code, Remote SSH |
| Frontend | React, Next.js |
| Backend | Python, Flask, Gunicorn |
| Database | MariaDB, PyMySQL |
| Web Server | Nginx |
| Container | Docker |
| Multi Container | Docker Compose |
| Container Registry | GHCR |
| CI/CD | GitHub Actions, Jenkins |
| Runner | Self-hosted Runner |
| Orchestration | Kubernetes, K3s |
| Ingress Controller | Traefik |
| Package Manager | Helm |

## 5. 저장소 구조

```text
ai-vision-cicd-textbook/
├── docs/
│   ├── index.html
│   ├── app.js
│   ├── style.css
│   ├── assets/
│   ├── images/
│   ├── logs/
│   └── Chapter 01~13 HTML
│
├── docker-lab/
│   ├── compose-config-study/
│   ├── compose-lab-1000/
│   ├── host-http/
│   ├── python-fullstack/
│   ├── python-fullstack-member/
│   └── storage/
│
├── k8s-lab/
│   ├── 01-pod/
│   ├── 02-deployment/
│   ├── 03-service/
│   ├── 04-ingress/
│   ├── 05-config/
│   ├── 06-storage/
│   ├── 07-registry/
│   ├── 08-fullstack/
│   └── 09-scaling/
│
├── jenkins-lab/
│   ├── Dockerfile
│   ├── compose.yaml
│   └── k8s/
│
├── .gitignore
└── README.md
```

## 6. CI/CD 아키텍처

```text
Developer
    |
    v
Git / GitHub
    |
    v
GitHub Actions / Jenkins
    |
    v
Build / Validation
    |
    v
Docker Image
    |
    v
GHCR
    |
    v
Kubernetes (K3s)
    |
    v
Traefik Ingress
    |
    v
Fullstack Application
```

## 7. 실습 소스

| 폴더 | 설명 |
|---|---|
| docker-lab | Docker 및 Docker Compose 실습 |
| python-fullstack | 팀장 기준 Fullstack 프로젝트 |
| python-fullstack-member | 팀원 협업 실습 프로젝트 |
| k8s-lab | Kubernetes 배포 및 운영 실습 |
| jenkins-lab | Jenkins 구축 및 CI/CD 실습 |

## 8. 실습 환경 구성 시 주의사항

본 저장소는 교육용 소스 코드 및 실습 설정을 제공합니다.

실제 운영 환경의 다음 파일은 별도로 구성해야 합니다.

- 환경 변수 파일 (.env)
- GitHub Personal Access Token
- GHCR 인증 정보
- Kubernetes Secret
- Kubernetes Kubeconfig
- TLS 인증서 및 개인키
- Jenkins Credentials

Node.js 의존성, Python 가상환경, 빌드 결과 및
운영 백업 파일은 저장소에 포함하지 않습니다.

각 실습에 필요한 환경 설정과 의존성은
웹교재의 해당 실습 절차에 따라 구성합니다.

## 9. 프로젝트 관리

- Repository: ai-vision-cicd-textbook
- Maintainer: lonen8188
- Default Branch: main
- Purpose: AI Vision 개발자 CI/CD 실무 교육
- Textbook: Chapter 01 ~ Chapter 13

## 10. 교육 자료

본 프로젝트는 AI Vision 개발자를 위한
실무 중심 교육 및 실습 자료입니다.
