#!/bin/bash

BUILD_DIR=$PWD/build

if [ ! -d "$BUILD_DIR" ]; then
    cmake -DCMAKE_BUILD_TYPE=Release -S . -B "$BUILD_DIR"
fi

cd "$BUILD_DIR"
make -j2


#make test_verbose
cd bin
./run_test