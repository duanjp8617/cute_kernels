cmake_minimum_required(VERSION 3.18)

project(cute_kernels LANGUAGES CXX CUDA)

option(DEBUG "Enable correctness checks in supported kernels" OFF)
option(PROFILE "Enable performance tests in supported kernels" OFF)

if(DEBUG AND PROFILE)
    message(FATAL_ERROR "DEBUG and PROFILE cannot be enabled together")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CUDA_STANDARD 17)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)
set(CMAKE_CUDA_EXTENSIONS OFF)

add_library(cutlass_headers INTERFACE)
target_include_directories(
    cutlass_headers
    SYSTEM INTERFACE
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/cutlass/include"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/cutlass/tools/util/include"
)

file(GLOB CUDA_SOURCES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/csrc/*.cu")

foreach(source IN LISTS CUDA_SOURCES)
    get_filename_component(target "${source}" NAME_WE)
    add_executable("${target}" "${source}")
    target_include_directories("${target}" PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/include")
    target_link_libraries("${target}" PRIVATE cutlass_headers)

    if(DEBUG)
        target_compile_definitions("${target}" PRIVATE DEBUG)
    elseif(PROFILE)
        target_compile_definitions("${target}" PRIVATE PROFILE)
    endif()
endforeach()
