우분투 20.04(Focal)를 베이스로 하여, 시스템 의존성 설치, 가상환경(venv) 생성, 그리고 gRPC 도구 라이브러리 설치를 포함한 Dockerfile임.
실제 운영 환경에서는 venv 없이 시스템 파이썬에 직접 설치하는 것이 일반적이나, 요청하신 대로 특정 경로에 가상환경을 구성하는 방식으로 작성함.
1. gRPC용 Dockerfile (Ubuntu 20.04 기반)

# 1. 우분투 20.04 베이스 이미지 사용FROM ubuntu:20.04
# 2. 환경 변수 설정 (인터랙티브 모드 방지 및 경로 설정)ENV DEBIAN_FRONTEND=noninteractiveENV VENV_DIR=/home/mjpark/work/pyenv_testENV PATH="$VENV_DIR/bin:$PATH"
# 3. 시스템 업데이트 및 필수 도구 설치RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    && rm -rf /var/lib/apt/lists/*
# 4. 작업 디렉토리 생성 및 가상환경 구축WORKDIR /appRUN mkdir -p $(dirname $VENV_DIR) && \
    python3 -m venv $VENV_DIR
# 5. 가상환경 내에서 gRPC 도구 설치# (가상환경의 pip를 직접 실행하여 환경 격리 유지)RUN $VENV_DIR/bin/pip install --upgrade pip && \
    $VENV_DIR/bin/pip install grpcio grpcio-tools
# 6. 소스 코드 및 .proto 파일 복사COPY . .
# 7. .proto 파일 빌드 (코드 생성)# chat.proto가 프로젝트 루트에 있다고 가정함RUN python3 -m grpc_tools.protoc -I. \
    --python_out=. \
    --grpc_python_out=. \
    chat.proto
# 8. gRPC 기본 포트 노출EXPOSE 50051
# 9. 서버 실행 (가상환경 내 파이썬 실행)CMD ["python3", "server.py"]

------------------------------
2. 빌드 및 실행 명령어
터미널에서 다음 명령어를 순서대로 실행함.

# 이미지 빌드 (이름: grpc-ubuntu-test)
docker build -t grpc-ubuntu-test .
# 컨테이너 실행 (포트 50051 연결)
docker run -d -p 50051:50051 --name my-grpc-app grpc-ubuntu-test

------------------------------
3. 주요 특징 설명

* 환경 격리: VENV_DIR 경로에 가상환경을 생성하여 호스트나 시스템 파이썬과 완전히 분리함.
* PATH 설정: ENV PATH를 통해 가상환경의 bin 폴더를 우선 참조하게 하여, 이후 python3나 pip 호출 시 자동으로 가상환경 버전을 사용함.
* 레이어 최적화: rm -rf /var/lib/apt/lists/*를 통해 빌드 후 불필요한 캐시를 삭제하여 이미지 용량을 줄임.
* 자동 빌드: 이미지 빌드 단계에서 protoc를 실행하므로, 컨테이너가 뜨자마자 즉시 서비스가 가능함.

주의: server.py와 chat.proto 파일이 Dockerfile과 같은 디렉토리에 있어야 빌드가 성공함.
이 Docker 환경을 docker-compose로 묶어서 클라이언트와 서버를 한꺼번에 띄우는 방법도 알아볼까요? 의존성(depends_on) 설정이 유용함.


