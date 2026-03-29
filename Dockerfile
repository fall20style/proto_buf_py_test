# 1. 우분투 20.04 베이스 이미지 사용
FROM ubuntu:20.04

# 2. 환경 변수 설정 (인터랙티브 모드 방지 및 경로 설정)
ENV DEBIAN_FRONTEND=noninteractive
ENV VENV_DIR=/home/mjpark/work/pyenv_test
ENV PATH="$VENV_DIR/bin:$PATH"

# 3. 시스템 업데이트 및 필수 도구 설치
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 4. 작업 디렉토리 생성 및 가상환경 구축
WORKDIR /app
RUN mkdir -p $(dirname $VENV_DIR) && \
    python3 -m venv $VENV_DIR

# 5. 가상환경 내에서 gRPC 도구 설치
# (가상환경의 pip를 직접 실행하여 환경 격리 유지)
RUN $VENV_DIR/bin/pip install --upgrade pip && \
    $VENV_DIR/bin/pip install grpcio grpcio-tools

# 6. 소스 코드 및 .proto 파일 복사
COPY . .

# 7. .proto 파일 빌드 (코드 생성)
# chat.proto가 프로젝트 루트에 있다고 가정함
RUN python3 -m grpc_tools.protoc -I. \
    --python_out=. \
    --grpc_python_out=. \
    greeter.proto

# 8. gRPC 기본 포트 노출
EXPOSE 50051

# 9. 서버 실행 (가상환경 내 파이썬 실행)
CMD ["python3", "grpc_server.py"]

