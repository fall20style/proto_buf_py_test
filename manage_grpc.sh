#!/bin/bash

# 1. 변수 설정 (기본값 변경)
PROTO_FILE="greeter.proto"
VENV_DIR="/home/mjpark/work/pyenv_test/my-env-3.14.3"

# 2. 도움말 출력
usage() {
    echo "사용법: $0 {init|build|server|client}"
    echo "  init   : 지정된 경로($VENV_DIR)에 가상환경 생성 및 패키지 설치"
    echo "  build  : .proto 파일을 파이썬 코드로 빌드"
    echo "  server : gRPC 서버 실행"
    echo "  client : gRPC 클라이언트 실행"
    exit 1
}

# 3. 가상환경 활성화 및 경로 생성 확인
activate_venv() {
    if [ ! -d "$VENV_DIR" ]; then
        echo "에러: 가상환경 경로($VENV_DIR)가 없습니다. 먼저 './manage_grpc.sh init'을 실행하세요."
        exit 1
    fi
    source "$VENV_DIR/bin/activate"
}

# 4. 명령어 처리
case "$1" in
    init)
        echo "가상환경 생성 경로: $VENV_DIR"
        # 디렉토리가 없으면 생성
        mkdir -p "$(dirname "$VENV_DIR")"
        python3 -m venv "$VENV_DIR"
        
        source "$VENV_DIR/bin/activate"
        pip install --upgrade pip
        pip install grpcio grpcio-tools
        echo "환경 설정 및 패키지 설치 완료."
        ;;

    build)
        activate_venv
        if [ ! -f "$PROTO_FILE" ]; then
            echo "에러: $PROTO_FILE 파일이 현재 디렉토리에 없습니다."
            exit 1
        fi
        echo "gRPC 코드 생성 중..."
        python3 -m grpc_tools.protoc -I. \
            --python_out=. \
            --grpc_python_out=. \
            "$PROTO_FILE"
        echo "빌드 성공: _pb2.py 및 _pb2_grpc.py 생성됨."
        ;;

    server)
        activate_venv
        echo "gRPC 서버 시작 (경로: $VENV_DIR)"
        python3 grpc_server.py
        ;;

    client)
        activate_venv
        echo "gRPC 클라이언트 시작 (경로: $VENV_DIR)"
        python3 grpc_client.py
        ;;

    *)
        usage
        ;;
esac

