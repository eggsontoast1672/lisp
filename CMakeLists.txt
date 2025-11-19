cmake_minimum_required(VERSION 3.20)
project(Lisp)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(lisp src/main.cpp)
target_include_directories(lisp PRIVATE include)
