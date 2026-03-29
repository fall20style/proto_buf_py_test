import grpc
import greeter_pb2
import greeter_pb2_grpc

def run():
    # 1. 서버 채널 연결
    with grpc.insecure_channel('localhost:50051') as channel:
        # 2. 클라이언트 스터브 생성
        stub = greeter_pb2_grpc.GreeterStub(channel)
        
        # 3. 요청 객체 생성 및 호출
        request = greeter_pb2.HelloRequest(name="gRPC-User")
        response = stub.SayHello(request)
        
        print(f"서버 응답: {response.message}")

if __name__ == "__main__":
    run()

