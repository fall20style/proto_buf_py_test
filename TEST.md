요청하신 경로를 기본값으로 반영하고, 우분투 환경에서 바로 사용할 수 있도록 다듬은 쉘 스크립트임.
수정된 manage_grpc.sh

#!/bin/bash
# 1. 변수 설정 (기본값 변경)
PROTO_FILE="chat.proto"
VENV_DIR="/home/mjpark/work/pyenv_test"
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
# 4. 명령어 처리case "$1" in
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
        python3 server.py
        ;;

    client)
        activate_venv
        echo "gRPC 클라이언트 시작 (경로: $VENV_DIR)"
        python3 client.py
        ;;

    *)
        usage
        ;;esac

실행 방법

   1. 권한 부여: chmod +x manage_grpc.sh
   2. 환경 구축: ./manage_grpc.sh init (이때 /home/mjpark/work/pyenv_test 경로에 가상환경이 생김)
   3. 코드 생성: ./manage_grpc.sh build
   4. 서버 실행: ./manage_grpc.sh server

추가 팁

* 경로 권한: /home/mjpark/work/ 디렉토리에 쓰기 권한이 있는지 미리 확인해야 함.
* 파일 위치: chat.proto, server.py, client.py는 이 스크립트와 같은 폴더에 있어야 정상 작동함.

혹시 서버 실행 시 로그를 파일로 남기거나, 특정 포트 번호를 인자로 넘기는 기능이 필요함?


