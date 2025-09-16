> [!CAUTION]
> **Redis-inference-optimization is no longer actively maintained or supported.**
>
> We are grateful to the redis-inference-optimization community for their interest and support.
> Previously, redis-inference-optimization was named RedisAI, but was renamed in Jan 2025 to reduce confusion around Redis' other AI offerings. To learn more about Redis' current AI offerings, visit [the Redis website](https://redis.io/redis-for-ai).

# Redis-inference-optimization
Redis-inference-optimization is a Redis module for executing Deep Learning/Machine Learning models and managing their data. Its purpose is being a "workhorse" for model serving, by providing out-of-the-box support for popular DL/ML frameworks and unparalleled performance. **Redis-inference-optimization both maximizes computation throughput and reduces latency by adhering to the principle of data locality**, as well as simplifies the deployment and serving of graphs by leveraging on Redis' production-proven infrastructure.

# Quickstart
Redis-inference-optimization is a Redis module. To run it you'll need a Redis server (v6.0.0 or greater), the module's shared library, and its dependencies.

The following sections describe how to get started with redis-inference-optimization.

## Docker
The quickest way to try redis-inference-optimization is by launching its official Docker container images.
### On a CPU only machine
```
docker run -p 6379:6379 redislabs/redisai:1.2.7-cpu-bionic
```

### On a GPU machine
For GPU support you will need a machine you'll need a machine that has Nvidia driver (CUDA 11.3 and cuDNN 8.1), nvidia-container-toolkit and Docker 19.03+ installed. For detailed information, checkout [nvidia-docker documentation](https://github.com/NVIDIA/nvidia-docker)

```
docker run -p 6379:6379 --gpus all -it --rm redislabs/redisai:1.2.7-gpu-bionic
```


## Building
You can compile and build the module from its source code. 

### Prerequisites
* Packages: git, python3, make, wget, g++/clang, & unzip
* CMake 3.0 or higher needs to be installed.
* CUDA 11.3 and cuDNN 8.1 or higher needs to be installed if GPU support is required.
* Redis v6.0.0 or greater.

### Get the Source Code
You can obtain the module's source code by cloning the project's repository using git like so:

```sh
git clone --recursive https://github.com/RedisAI/redis-inference-optimization
```

Switch to the project's directory with:

```sh
cd redis-inference-optimization
```

### Building the Dependencies
Use the following script to download and build the libraries of the various redis-inference-optimization backends (TensorFlow, PyTorch, ONNXRuntime) for CPU only:

```sh
bash get_deps.sh
```

Alternatively, you can run the following to fetch the backends with GPU support.

```sh
bash get_deps.sh gpu
```

### Building the Module
Once the dependencies have been built, you can build the redis-inference-optimization module with:

```sh
make -C opt clean ALL=1
make -C opt
```

Alternatively, run the following to build redis-inference-optimization with GPU support:

```sh
make -C opt clean ALL=1
make -C opt GPU=1
```

### Backend Dependancy

Redis-inference-optimization currently supports PyTorch (libtorch), Tensorflow (libtensorflow), TensorFlow Lite, and ONNXRuntime as backends. This section shows the version map between redis-inference-optimization and supported backends. This extremely important since the serialization mechanism of one version might not match with another. For making sure your model will work with a given redis-inference-optimization version, check with the backend documentation about incompatible features between the version of your backend and the version redis-inference-optimization is built with.


| redis-inference-optimization | PyTorch  | TensorFlow | TFLite | ONNXRuntime |
|:--------|:--------:|:----------:|:------:|:-----------:|
| 1.0.3   |  1.5.0   |   1.15.0   | 2.0.0  |    1.2.0    |
| 1.2.7   |  1.11.0  |   2.8.0    | 2.0.0  |   1.11.1    |
| master  |  1.11.0  |   2.8.0    | 2.0.0  |   1.11.1    |

Note: Keras and TensorFlow 2.x are supported through graph freezing. 

## Loading the Module
To load the module upon starting the Redis server, simply use the `--loadmodule` command line switch, the `loadmodule` configuration directive or the [Redis `MODULE LOAD` command](https://redis.io/commands/module-load) with the path to module's library.

For example, to load the module from the project's path with a server command line switch use the following:

```sh
redis-server --loadmodule ./install-cpu/redis-inference-optimization.so
```

### Give it a try

Once loaded, you can interact with redis-inference-optimization using redis-cli. 

### Client libraries
Some languages already have client libraries that provide support for redis-inference-optimization's commands. The following table lists the known ones:

| Project            | Language              | License      | Author                                           | URL                                                         |
| -------            | --------              | -------      | ------                                           | ---                                                         |
| JredisAI           | Java                  | BSD-3        | [Redis](https://redis.io)                        | [Github](https://github.com/RedisAI/JRedisAI)               |
| redisAI-py         | Python                | BSD-3        | [Redis](https://redis.io)                        | [Github](https://github.com/redisAI/redisAI-py)             |
| redisAI-go         | Go                    | BSD-3        | [Redis](https://redis.io)                        | [Github](https://github.com/RedisAI/redisAI-go)             |
| redisAI-js         | Typescript/Javascript | BSD-3        | [Redis](https://redis.io)                        | [Github](https://github.com/redisAI/redisAI-js)             |
| redis-modules-sdk  | TypeScript            | BSD-3-Clause | [Dani Tseitlin](https://github.com/danitseitlin) | [Github](https://github.com/danitseitlin/redis-modules-sdk) |
| redis-modules-java | Java                  | Apache-2.0   | [dengliming](https://github.com/dengliming)      | [Github](https://github.com/dengliming/redis-modules-java)  |
| smartredis         | C++                   | BSD-2-Clause | [Cray Labs](https://github.com/CrayLabs)         | [Github](https://github.com/CrayLabs/SmartRedis)            |
| smartredis         | C                     | BSD-2-Clause | [Cray Labs](https://github.com/CrayLabs)         | [Github](https://github.com/CrayLabs/SmartRedis)            |
| smartredis         | Fortran               | BSD-2-Clause | [Cray Labs](https://github.com/CrayLabs)         | [Github](https://github.com/CrayLabs/SmartRedis)            |
| smartredis         | Python                | BSD-2-Clause | [Cray Labs](https://github.com/CrayLabs)         | [Github](https://github.com/CrayLabs/SmartRedis)            |

## License
Redis-inference-optimization is licensed under your choice of the Redis Source Available License 2.0 (RSALv2) or the Server Side Public License v1 (SSPLv1).


## Custom Build with Different PyTorch Versions and GPU Architectures

This repository has been extended to allow building `redis-inference-optimization` with **custom PyTorch versions** and support for **any NVIDIA GPU architecture**.  
This flexibility allows you to tailor the build to your hardware setup instead of being restricted to precompiled binaries.  

> **Note:** This setup has been tested with **CUDA 12.6** and **CUDA 12.8**, along with **cuDNN 9.5.0**. The same cuDNN version works reliably with both CUDA versions.

### Repository Changes and Custom Docker Build

In this repository, the following changes have been added to support custom builds:

- A **Dockerfile** has been added that allows building images for **any version of Redis and CUDA**.  
- This Dockerfile includes only the **PyTorch backend**, which matches our specific requirements and to keep the image size small.  
- You can now choose **any PyTorch version** for which you want to build the Docker images.

#### Current PyTorch Version

The current version of `redis-inference-optimization` includes:

- **PyTorch version:** 2.8.0  
- **PyTorch build:** cu126

#### Changing PyTorch Version for the Build

You can customize the PyTorch version used in the build process by modifying the `get_deps.sh` script located in the root folder of the project. This allows you to build Docker images with any supported PyTorch release.

**To change the PyTorch & cu version for building:**  
You can update the value of these variables with your required version.
```
PT_VERSION="2.8.0"
PT_BUILD="c128"  # PyTorch build compatible with CUDA 12.8
```
After updating these variables, you can rebuild `redis-inference-optimization` by following the commands described in [step-5 of building](#step-5-building-module).


### Prerequisites for building the project & Docker Image
The prerequisites are the same as the official build process:

- Packages: `git`, `python3`, `make`, `wget`, `g++/clang`, and `unzip`
- CMake 3.0 or higher
- CUDA and cuDNN (matching your GPU driver and architecture)
- Redis v6.0.0 or greater
- Docker should be installed

### Step 1: Install System Packages and Build Redis

First, install the required packages and build Redis from source:

```
sudo apt-get update
sudo apt-get install -y git python3 make wget g++ unzip cmake

wget http://download.redis.io/releases/redis-6.2.6.tar.gz
tar xzf redis-6.2.6.tar.gz
cd redis-6.2.6
make
sudo make install
```

### Step 2: Install CUDA Toolkit and cuDNN

To enable GPU support, you need to install **CUDA Toolkit** and **cuDNN**. This guide demonstrates installation using specific versions as examples, but you can choose any version based on your requirements. The installation uses a **local runfile** for CUDA Toolkit and a **local deb package** for cuDNN.

#### Step 2.1: Installing CUDA Toolkit

For example, to install **CUDA 12.8** using the local runfile:  

```
wget https://developer.download.nvidia.com/compute/cuda/12.8.0/local_installers/cuda_12.8.0_570.86.10_linux.run
sudo sh cuda_12.8.0_570.86.10_linux.run
```
During installation, **accept the license agreement** and **select only the CUDA Toolkit**. No other components are required.

You can browse the archive for CUDA 12.8 or select any other CUDA version as needed:  
[CUDA 12.8 Download Archive](https://developer.nvidia.com/cuda-12-8-0-download-archive?target_os=Linux&target_arch=x86_64&Distribution=Ubuntu&target_version=24.04&target_type=runfile_local)

#### Step 2.2: Installing cuDNN

For example, to install **cuDNN 9.5.0** using the local deb package, which works with both **CUDA 12.6** and **12.8**:  

```
wget https://developer.download.nvidia.com/compute/cudnn/9.5.0/local_installers/cudnn-local-repo-ubuntu2404-9.5.0_1.0-1_amd64.deb
sudo dpkg -i cudnn-local-repo-ubuntu2404-9.5.0_1.0-1_amd64.deb
sudo cp /var/cudnn-local-repo-ubuntu2404-9.5.0/cudnn-*-keyring.gpg /usr/share/keyrings/
sudo apt-get update
sudo apt-get -y install cudnn
```
You can browse the archive for cuDNN 9.5.0 or select any other version as needed:  
[cuDNN 9.5.0 Download Archive](https://developer.nvidia.com/cudnn-9-5-0-download-archive?target_os=Linux&target_arch=x86_64&Distribution=Ubuntu&target_version=24.04&target_type=deb_local)

### Step 3: Get the Source Code

You can obtain the module's source code by cloning the project's repository using git:

```sh
git clone --recursive https://github.com/ahsanhabibschulz/redis-inference-optimization
cd redis-inference-optimization
```

### Step 4: Building Dependencies

To enable GPU support for `redis-inference-optimization`, you can build the backends with GPU capabilities. The repository includes a script to handle downloading and building the necessary libraries.

```
bash get_deps.sh gpu
```

If you make any changes in the `get_deps.sh` file, such as updating the PyTorch build version, you need to run the command with `FORCE=1` to override existing dependencies.
```
FORCE=1 bash get_deps.sh gpu

```

### Step 5: Building Module

Run the following command to build `redis-inference-optimization` with GPU support

```
make -C opt clean ALL=1
make -C opt GPU=1
```

### Step 6: Building the Docker Image

Once the `redis-inference-optimization` module has been built, you can create a Docker image using the provided Dockerfile. This Dockerfile supports **custom Redis versions** and **CUDA versions**, with the PyTorch backend included.
`ARG REDIS_VERSION` and `ARG CUDA_VERSION_TAG` allow selecting the Redis and CUDA versions.

**Example command to build Docker image for Redis 6.0 and CUDA 12.8:**

```
docker build \
  --build-arg REDIS_VERSION=6.0 \
  --build-arg CUDA_TAG=12.8.1-runtime-ubuntu24.04 \
  -t redisai-gpu:test .
```
**Example command to run container from Docker image**
```
docker run -d -p 6379:6379 redisai-gpu:test
```