#!/bin/bash
set -e

export LFS=/mnt/lfs

echo "Downloading LFS 13.0 package bundle from HK mirror..."
cd $LFS/sources
wget https://mirror-hk.koddos.net/lfs/lfs-packages/lfs-packages-13.0.tar

echo "Extracting..."
tar -xf lfs-packages-13.0.tar -C $LFS/sources
mv $LFS/sources/13.0/* $LFS/sources/
rm -rf $LFS/sources/13.0
rm $LFS/sources/lfs-packages-13.0.tar

echo "Verifying checksums..."
pushd $LFS/sources
md5sum -c md5sums
popd

echo "All sources ready."
