#!/bin/bash

export CC=clang
export CXX=clang++

argc=$#
if [ $argc -gt 0 ]
then
    arg1="$1"
else
    arg1 = ""
fi

if [ "$argc" == "0" ]
then  #these are as close to what Azure Sphere uses as possible
    rm -rf cmake/*
    cd cmake
    cmake -Duse_openssl=FALSE -Duse_wolfssl=TRUE \
	        -DcompileOption_C="-fPIC" -Ddont_use_uploadtoblob=ON \
	        -Drun_e2e_tests=FALSE -Drun_longhaul_tests=FALSE \
	        -Duse_mqtt=TRUE -Duse_http=FALSE -Duse_amqp=FALSE \
	        -Drun_unittests=FALSE -Dbuild_javawrapper=FALSE -Dskip_samples=TRUE \
	        -Dno_logging=TRUE \
	        -Duse_prov_client=TRUE \
          -DCMAKE_INSTALL_MESSAGE=LAZY \
          ..
          #-DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
          
    # Removed compileOptions "-lm"
    # Line was -DcompileOption_C="-lm -fPIC"

    echo "y to continue to build: "
    read ans
    if [ "$ans" != "y" ]; then
        exit 0
    fi
elif [ "$arg1" == "-h" ] || [ "$arg1" == "--help" ]
then
    echo 'no args for clean build, 
    -b to just build (skip configure), 
    -u to configure, build and run unit tests'
    exit 0
elif [ "$arg1" == "-u" ] # unit testing requires http and blob args to be not set
then
    rm -rf cmake/*
    cd cmake
    cmake -Duse_openssl=FALSE -Duse_wolfssl=TRUE \
	        -DcompileOption_C="-fPIC" \
	        -Drun_e2e_tests=FALSE -Drun_longhaul_tests=FALSE \
	        -Duse_mqtt=TRUE -Duse_amqp=FALSE \
	        -Drun_unittests=TRUE \
          -Dbuild_javawrapper=FALSE -Dskip_samples=TRUE \
	        -Dno_logging=TRUE \
	        -Duse_prov_client=TRUE \
          -DCMAKE_INSTALL_MESSAGE=LAZY \
          ..

    echo "y to continue to build: "
    read ans

    if [ "$ans" != "y" ]
    then
        exit 0
    fi
fi
    
cmake --build .

if [ "$arg1" == "-u" ]
then
    echo "y to continue to tests: "
    read ans2
    if [ "$ans2" == "y" ]
    then
        ctest -C "debug"
    fi
fi
