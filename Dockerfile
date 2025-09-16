# DockerFile for CUDA 12.8.1 and 12.6.3
ARG REDIS_VERSION=6.0
ARG CUDA_VERSION_TAG=12.8.1-cudnn-runtime-ubuntu24.04

FROM redis:${REDIS_VERSION} AS redis
FROM nvidia/cuda:${CUDA_VERSION_TAG}

ARG REDIS_VERSION
ARG CUDA_VERSION_TAG

ENV REDIS_MODULES=/usr/lib/redis/modules
RUN mkdir -p $REDIS_MODULES

COPY bin/linux-x64-release/install-gpu/redisai.so $REDIS_MODULES/
COPY bin/linux-x64-release/install-gpu/backends/redisai_torch/ $REDIS_MODULES/backends/redisai_torch/
COPY --from=redis /usr/local/bin/redis* /usr/local/bin/

WORKDIR /data
EXPOSE 6379
CMD ["/usr/local/bin/redis-server", "--loadmodule", "/usr/lib/redis/modules/redisai.so"]
