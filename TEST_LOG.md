## Test log 2026-03-30 00:21 
```
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ docker compose up --build -d
WARN[0000] /home/mjpark/work/proto_buf_py_test/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion
Compose can now delegate builds to bake for better performance.
To do so, set COMPOSE_BAKE=true.
[+] Building 14.7s (20/20) FINISHED                                                                  docker:default
=> [grpc-server internal] load build definition from Dockerfile                                               0.2s
=> => transferring dockerfile: 1.25kB                                                                         0.0s
=> [grpc-client internal] load metadata for docker.io/library/ubuntu:20.04                                    1.9s
=> [grpc-server internal] load .dockerignore                                                                  0.2s
=> => transferring context: 2B                                                                                0.0s
=> [grpc-client 1/7] FROM docker.io/library/ubuntu:20.04@sha256:8feb4d8ca5354def3d8fce243717141ce31e2c428701  0.0s
=> [grpc-server internal] load build context                                                                  0.2s
=> => transferring context: 4.89kB                                                                            0.0s
=> CACHED [grpc-client 2/7] RUN apt-get update && apt-get install -y     python3     python3-pip     python3  0.0s
=> CACHED [grpc-client 3/7] WORKDIR /app                                                                      0.0s
=> CACHED [grpc-client 4/7] RUN mkdir -p $(dirname /home/mjpark/work/pyenv_test) &&     python3 -m venv /hom  0.0s
=> CACHED [grpc-client 5/7] RUN /home/mjpark/work/pyenv_test/bin/pip install --upgrade pip &&     /home/mjpa  0.0s
=> [grpc-server 6/7] COPY . .                                                                                 2.3s
=> [grpc-server 7/7] RUN python3 -m grpc_tools.protoc -I.     --python_out=.     --grpc_python_out=.     gre  3.3s
=> [grpc-server] exporting to image                                                                           1.2s
=> => exporting layers                                                                                        0.9s
=> => writing image sha256:84de4a8e03268139205cc6c5e4a8a523fb1a60a7aa53773cc4e8f61d807db078                   0.0s
=> => naming to docker.io/library/proto_buf_py_test-grpc-server                                               0.1s
=> [grpc-server] resolving provenance for metadata file                                                       0.0s
=> [grpc-client internal] load build definition from Dockerfile                                               0.4s
=> => transferring dockerfile: 1.25kB                                                                         0.0s
=> [grpc-client internal] load .dockerignore                                                                  0.4s
=> => transferring context: 2B                                                                                0.0s
=> [grpc-client internal] load build context                                                                  0.2s
=> => transferring context: 3.04kB                                                                            0.0s
=> CACHED [grpc-client 6/7] COPY . .                                                                          0.0s
=> CACHED [grpc-client 7/7] RUN python3 -m grpc_tools.protoc -I.     --python_out=.     --grpc_python_out=.   0.0s
=> [grpc-client] exporting to image                                                                           0.3s
=> => exporting layers                                                                                        0.0s
=> => writing image sha256:025535469377f9434b96512f284c52a9c9ce3431290948205707467668fa43fb                   0.0s
=> => naming to docker.io/library/proto_buf_py_test-grpc-client                                               0.1s
=> [grpc-client] resolving provenance for metadata file                                                       0.3s
[+] Running 4/4
✔ grpc-client                      Built                                                                      0.0s
✔ grpc-server                      Built                                                                      0.0s
✔ Container grpc-server-container  Started                                                                   18.6s
✔ Container grpc-client-container  Started                                                                    5.3s
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ docker-compose logs -f grpc-client
/usr/bin/docker-compose:6: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
from pkg_resources import load_entry_point
ERROR: Version in "./docker-compose.yml" is unsupported. You might be seeing this error because you're using the wrong Compose file version. Either specify a supported version (e.g "2.2" or "3.3") and place your service definitions under the `services` key, or omit the `version` key and place your service definitions at the root of the file to use version 1.
For more on the Compose file format versions, see https://docs.docker.com/compose/compose-file/
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ docker compose logs -f grpc-client
WARN[0000] /home/mjpark/work/proto_buf_py_test/docker-compose.yml: the attribute `version` is obsolete, it will be i
gnored, please remove it to avoid potential confusion
grpc-client-container  | Traceback (most recent call last):
grpc-client-container  |   File "grpc_client.py", line 18, in <module>
grpc-client-container  |     run()
grpc-client-container  |   File "grpc_client.py", line 13, in run
grpc-client-container  |     response = stub.SayHello(request)
grpc-client-container  |   File "/home/mjpark/work/pyenv_test/lib/python3.8/site-packages/grpc/_channel.py", line 1181, in __call__
grpc-client-container  |     return _end_unary_response_blocking(state, call, False, None)
grpc-client-container  |   File "/home/mjpark/work/pyenv_test/lib/python3.8/site-packages/grpc/_channel.py", line 1006, in _end_unary_response_blocking
grpc-client-container  |     raise _InactiveRpcError(state)  # pytype: disable=not-instantiable
grpc-client-container  | grpc._channel._InactiveRpcError: <_InactiveRpcError of RPC that terminated with:
grpc-client-container  |        status = StatusCode.UNAVAILABLE
grpc-client-container  |        details = "failed to connect to all addresses; last error: UNKNOWN: ipv4:127.0.0.1:50051: Failed to connect to remote host: connect: Connection refused (111)"
grpc-client-container  |        debug_error_string = "UNKNOWN:Error received from peer  {created_time:"2026-03-29T15:17:36.412214787+00:00", grpc_status:14, grpc_message:"failed to connect to all addresses; last error: UNKNOWN: ipv4:127.0.0.1:50051: Failed to connect to remote host: connect: Connection refused (111)"}"
grpc-client-container  | >
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ vi .
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ vi .
(my-env-3.14.3) mjpark@mjpark-Samsung-Desktop-System:~/work/proto_buf_py_test$ docker compose down
WARN[0000] /home/mjpark/work/proto_buf_py_test/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion
[+] Running 3/3
✔ Container grpc-client-container     Removed                                                                                                                                         0.1s
✔ Container grpc-server-container     Removed                                                                                                                                        12.3s
✔ Network proto_buf_py_test_grpc-net  Removed                                                                                                                                         0.6s
```
