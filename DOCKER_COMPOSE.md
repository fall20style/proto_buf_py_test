docker-compose를 사용하면 서버와 클라이언트를 각각의 컨테이너로 분리하여 관리할 수 있으며, 네트워크 설정과 실행 순서를 자동으로 제어할 수 있음.
------------------------------
1. 프로젝트 구조 (예시)
파일들이 아래와 같이 배치되어 있다고 가정함.

project/
├── Dockerfile          # 이전 답변에서 작성한 Ubuntu 20.04 기반 파일
├── docker-compose.yml  # 서비스 정의 파일
├── chat.proto          # Protobuf 정의
├── server.py           # gRPC 서버 코드
└── client.py           # gRPC 클라이언트 코드

------------------------------
2. docker-compose.yml 작성
두 개의 서비스를 정의함. 클라이언트는 서버가 준비될 때까지 기다리도록 설정함.

version: '3.8'
services:
  # 1. gRPC 서버 서비스
  grpc-server:
    build: .
    container_name: grpc-server-container
    ports:
      - "50051:50051"
    networks:
      - grpc-net
    restart: always

  # 2. gRPC 클라이언트 서비스
  grpc-client:
    build: .
    container_name: grpc-client-container
    # 서버 실행 후 실행되도록 의존성 설정
    depends_on:
      - grpc-server
    networks:
      - grpc-net
    # 클라이언트는 서버 호출 후 종료되지 않게 하거나 특정 로직 실행
    command: ["python3", "client.py"]
networks:
  grpc-net:
    driver: bridge

------------------------------
3. 클라이언트 코드 수정 팁 (client.py)
컨테이너 환경에서는 localhost가 아닌 서비스 이름으로 접속해야 함.

# 수정 전# channel = grpc.insecure_channel('localhost:50051')
# 수정 후 (docker-compose의 서비스 이름 사용)channel = grpc.insecure_channel('grpc-server:50051')

------------------------------
4. 실행 및 관리 명령어
① 서비스 빌드 및 실행 (백그라운드)

docker compose up --build -d

② 클라이언트 실행 결과 확인 (로그)

docker compose logs -f grpc-client

③ 서비스 종료 및 컨테이너 삭제

docker compose down

------------------------------
5. 주요 특징 요약

* 서비스 이름 기반 통신: grpc-server라는 이름을 도메인처럼 사용하여 내부 네트워크 통신 가능.
* depends_on: 서버 컨테이너가 먼저 시작되도록 순서를 보장함 (단, 서버 앱의 '완전한 준비'까지는 보장하지 않으므로 코드 내 재시도 로직 권장).
* 일괄 관리: 이미지 빌드부터 네트워크 구성까지 명령어 한 줄로 자동화됨.

팁: 클라이언트가 1회성 실행 후 종료되는 구조라면, docker-compose run grpc-client 명령어를 통해 필요할 때만 수동으로 호출할 수도 있음.
다음 단계로 서버 상태를 모니터링하거나 볼륨(Volume)을 연결하여 코드를 실시간 수정하는 방법이 궁금함?로직에 대한 추가 질문이 있으신가요?


