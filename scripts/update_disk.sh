#!/bin/bash

mkdir -p ./mnt
sudo mount ./make/disk.img ./mnt

# Only execute these lines at the first time
#sudo cp /usr/riscv64-linux-gnu/lib/ld-linux-riscv64-lp64d.so.1 ./mnt/lib/
#sudo cp /usr/riscv64-linux-gnu/lib/libc.so.6 ./mnt/lib/
#sudo cp /usr/riscv64-linux-gnu/lib/libm.so.6 ./mnt/lib/
#sudo cp /usr/riscv64-linux-gnu/lib/libresolv.so.2 ./mnt/lib/
#sudo cp /usr/riscv64-linux-gnu/lib/libatomic.so.1 ./mnt/lib/
#ls ./mnt/lib/

sudo mkdir -p ./mnt/btp/
sudo cp ../stress-ng-master/stress-ng ./mnt/btp/
ls ./mnt/btp/

sudo mkdir -p ./mnt/testcases

#LTP=/home/cloud/gitWork/ltp/build_riscv64/testcases/bin
#sudo cp -f ${LTP}/mmap[[:digit:]]* ./mnt/testcases/
#sudo cp -f ${LTP}/munmap[[:digit:]]* ./mnt/testcases/
#sudo cp -f ${LTP}/open[[:digit:]]* ./mnt/testcases/
#sudo cp -f ${LTP}/read[[:digit:]]* ./mnt/testcases/
#sudo cp -f ${LTP}/write[[:digit:]]* ./mnt/testcases/
#sudo cp -f ${LTP}/close[[:digit:]]* ./mnt/testcases/
#ls -l ./mnt/testcases

#sudo cp /tmp/syscalls ./mnt/testcases/
#sudo cp /tmp/runltp ./mnt/testcases/

sudo umount ./mnt
rm -rf ./mnt
