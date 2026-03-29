gRPC 프로젝트를 시작하고 코드를 생성하여 서버/클라이언트를 구동하는 데 필요한 핵심 Python 명령어임.
------------------------------
1. 필수 패키지 설치
gRPC 엔진과 코드 생성 도구(protoc)를 설치함.

pip install grpcio grpcio-tools

2. Protobuf 및 gRPC 코드 생성
.proto 파일(예: chat.proto)을 읽어서 파이썬 통신 코드를 자동 생성함.

python -m grpc_tools.protoc \
    -I. \
    --python_out=. \
    --grpc_python_out=. \
    chat.proto


* -I.: 현재 디렉토리를 프로토 경로로 지정함.
* --python_out=.: 메시지 직렬화 파일(_pb2.py) 생성 위치임.
* --grpc_python_out=.: 서버/클라이언트 스터브 파일(_pb2_grpc.py) 생성 위치임.

3. 서버 실행
작성한 서버 로직 파일(server.py)을 구동함.

python server.py

4. 클라이언트 실행
서버에 요청을 보내는 클라이언트 파일(client.py)을 구동함.

python client.py

------------------------------
[참고] 가상환경(venv) 권장 절차
프로젝트별 의존성 관리를 위해 아래 순서로 진행하는 것을 권장함.

# 1. 가상환경 생성 및 활성화
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
# 2. 패키지 설치
pip install grpcio grpcio-tools
# 3. 코드 생성 및 실행 (위 명령어와 동일)

이 명령어들을 하나로 묶은 Makefile이나 Shell 스크립트 작성법도 궁금함? 자동화해두면 편리함.


