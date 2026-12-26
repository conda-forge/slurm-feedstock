# Slurm 22.05 uses empty parameter lists for callbacks with arguments.
export CFLAGS="${CFLAGS} -std=gnu17"

./configure --prefix=$PREFIX --sysconfdir=$PREFIX
make -j$CPU_COUNT
make install
make check
mv $PREFIX/sbin/* $PREFIX/bin/
