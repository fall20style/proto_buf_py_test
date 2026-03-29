

### 환경설정
```
pip install grpcio grpcio-tools
```

### 파이썬 코드 생성 (명령어 실행 시 현재 폴더에 파일 생성됨)
```
python -m grpc_tools.protoc -I. --python_out=. --grpc_python_out=. greeter.proto
```

- 생성되는 파일: greeter_pb2.py (메시지 객체), greeter_pb2_grpc.py (서비스 클래스)
