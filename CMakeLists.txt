cmake_minimum_required(VERSION 3.18)

project(cute_kernels LANGUAGES CXX CUDA)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CUDA_STANDARD 17)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)
set(CMAKE_CUDA_EXTENSIONS OFF)

add_library(cutlass_headers INTERFACE)
target_include_directories(
    cutlass_headers
    SYSTEM INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/third_party/cutlass/include"
)

file(GLOB CUDA_SOURCES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/csrc/*.cu")

foreach(source IN LISTS CUDA_SOURCES)
    get_filename_component(target "${source}" NAME_WE)
    add_executable("${target}" "${source}")
    target_include_directories("${target}" PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/include")
    target_link_libraries("${target}" PRIVATE cutlass_headers)
endforeach()
