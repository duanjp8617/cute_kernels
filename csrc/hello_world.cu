#include <cuda_runtime.h>
#include <cutlass/version.h>

#include <cstdio>

__global__ void hello_world_kernel() {
    printf(
        "Hello, world from CUTLASS %d.%d.%d!\n",
        CUTLASS_MAJOR,
        CUTLASS_MINOR,
        CUTLASS_PATCH
    );
}

int main() {
    hello_world_kernel<<<1, 1>>>();

    const cudaError_t launch_error = cudaGetLastError();
    if (launch_error != cudaSuccess) {
        std::fprintf(stderr, "CUDA launch failed: %s\n", cudaGetErrorString(launch_error));
        return 1;
    }

    const cudaError_t sync_error = cudaDeviceSynchronize();
    if (sync_error != cudaSuccess) {
        std::fprintf(stderr, "CUDA synchronization failed: %s\n", cudaGetErrorString(sync_error));
        return 1;
    }

    return 0;
}
