import grpc
from concurrent import futures
import greeter_pb2
import greeter_pb2_grpc

# 1. 서비스 로직 구현
class Greeter(greeter_pb2_grpc.GreeterServicer):
    def SayHello(self, request, context):
        print(f"수신된 요청 이름: {request.name}")
        return greeter_pb2.HelloReply(message=f"Hello, {request.name}! (gRPC Server)")

def serve():
    # 2. 서버 설정 (스레드 풀 사용)
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    greeter_pb2_grpc.add_GreeterServicer_to_server(Greeter(), server)
    
    # 3. 포트 오픈 및 시작
    server.add_insecure_port('[::]:50051')
    print("gRPC 서버가 50051 포트에서 시작됨...")
    server.start()
    server.wait_for_termination()

if __name__ == "__main__":
    serve()

