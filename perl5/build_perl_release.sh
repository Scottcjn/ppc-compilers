#!/bin/bash
# Release build of Perl 5.44.0 for Mac OS X 10.5 PowerPC: relocatable, Apple gcc only,
# staged with DESTDIR (no sudo, nothing installed). Output: perl-5.44.0-leopard-ppc.tar.gz
set -e
V=5.44.0; SHA=3b855066b92491cb40e86affb1ca57d1a388aa43e51b91c7806a32c2f65f96c3
SRC=$HOME/oldmac-tls/src/perl-$V.tar.gz
TS=$(date +%Y%m%d%H%M%S); W=$HOME/oldmac-tls/build/perl-release-$TS; STAGE=$W/stage; OUT=$HOME/oldmac-tls/release
export MACOSX_DEPLOYMENT_TARGET=10.5
echo "== start $(date) in $W"
[ "$($HOME/opt/perl-5.44/bin/perl -MDigest::SHA -e 'print Digest::SHA->new(256)->addfile($ARGV[0])->hexdigest' $SRC)" = $SHA ] || { echo "SHA256 MISMATCH"; exit 1; }
echo "sha256 ok"
mkdir -p $W $OUT && cd $W && tar xzf $SRC && cd perl-$V
./Configure -des -Dprefix=/usr/local/perl-5.44 -Duserelocatableinc -Dcc=/usr/bin/gcc \
  -Dman1dir=none -Dman3dir=none -Dcf_email=none -Dperladmin=none
make -j2
echo "== make test $(date)"
TEST_JOBS=2 make test_harness > $W/make-test.log 2>&1 || true
tail -n 25 $W/make-test.log
echo "== install to stage $(date)"
make install DESTDIR=$STAGE > $W/install.log 2>&1
P=$STAGE/usr/local/perl-5.44
mkdir -p $P/share/doc/perl-$V
cp Artistic Copying README $P/share/doc/perl-$V/
cat > $P/share/doc/perl-$V/NOTICE <<NOTICE
Perl $V, built for Mac OS X 10.5 Leopard PowerPC (Power Mac G5, 10.5.9) on $(date -u +%Y-%m-%d).
Source: https://www.cpan.org/src/5.0/perl-$V.tar.gz  sha256 $SHA
Configure: -Dprefix=/usr/local/perl-5.44 -Duserelocatableinc -Dcc=/usr/bin/gcc (Apple gcc 4.0.1)
Relocatable: @INC is found relative to bin/perl, so this folder can live anywhere.
Perl is free software under the Artistic License or the GNU GPL (see Artistic, Copying).
Packaged by Elyan Labs for https://github.com/Scottcjn/ppc-compilers
NOTICE
cp $HOME/oldmac-tls/build_perl_release.sh $P/share/doc/perl-$V/build_perl_release.sh
cd $STAGE/usr/local && tar czf $OUT/perl-$V-leopard-ppc.tar.gz perl-5.44
echo "== relocation test $(date)"
R=$W/reloc-test/some/other/place; mkdir -p $R && cd $R && tar xzf $OUT/perl-$V-leopard-ppc.tar.gz
RP=$R/perl-5.44/bin/perl
$RP -v | sed -n 2p
$RP -e 'print "INC[0]=$INC[0]\n"'
$RP -MDigest::SHA -MStorable -MEncode -MTime::HiRes -MJSON::PP -MHTTP::Tiny -MIO::Compress::Gzip -MList::Util=sum \
  -e 'print "modules ok, sha256(g5)=", substr(Digest::SHA::sha256_hex("g5"),0,16), " sum=", sum(1..10), "\n"'
otool -L $RP
du -sh $R/perl-5.44
ls -l $OUT/perl-$V-leopard-ppc.tar.gz
$HOME/opt/perl-5.44/bin/perl -MDigest::SHA -e 'print Digest::SHA->new(256)->addfile($ARGV[0])->hexdigest, "  perl-'$V'-leopard-ppc.tar.gz\n"' $OUT/perl-$V-leopard-ppc.tar.gz | tee $OUT/perl-$V-leopard-ppc.tar.gz.sha256
echo "== done $(date)"
