cmake_minimum_required(VERSION 3.1)
#project (lagui)

file(GLOB_RECURSE SOURCE_FILES 
	./**.c
	./**.cpp)
	
# Add header files
file(GLOB_RECURSE HEADER_FILES 
	./**.h
	./**.hpp)

add_definitions(-w)

add_library(lagui ${HEADER_FILES} ${SOURCE_FILES})
