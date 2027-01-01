# Perl for PowerPC Mac OS X

## Perl 5.44.0 for Leopard (recommended)

`perl-5.44.0-leopard-ppc.tar.gz` (16 MB) is a complete, **relocatable** Perl:
`perl`, `cpan`, `perldoc` and the full standard library. Unpack it anywhere;
Perl finds its libraries relative to its own `bin/perl`.

```bash
# check the download (Leopard has no shasum; any Perl or Python works)
cat perl-5.44.0-leopard-ppc.tar.gz.sha256
#   9d44a7c6b7c2fb110b257093bec6a12df49115ec5edc062ff2c06864d44c03d7

cd /usr/local                        # or ~/opt, or anywhere
sudo tar xzf /path/to/perl-5.44.0-leopard-ppc.tar.gz
export PATH=/usr/local/perl-5.44/bin:$PATH
perl -v                              # This is perl 5, version 44, subversion 0
```

| | |
|---|---|
| Built on | Power Mac G5, Mac OS X 10.5.9, December 2026 |
| Compiler | Apple gcc 4.0.1 (no GCC 10 runtime needed) |
| Links to | `/usr/lib` system libraries only |
| Tests | Perl's full suite on the G5: 2,939 files, 1,355,254 tests, **PASS** |
| Relocation | unpacked into an unrelated folder: `@INC` follows, Digest::SHA, Storable, Encode, JSON::PP, HTTP::Tiny, IO::Compress::Gzip load |
| Source | [perl-5.44.0.tar.gz](https://www.cpan.org/src/5.0/perl-5.44.0.tar.gz), sha256 `3b855066…f96c3` |
| Build script | [`build_perl_release.sh`](build_perl_release.sh) |
| License | Perl's Artistic License or GPL, included in `share/doc/perl-5.44.0/` |

Built on Leopard; not yet tried on 10.4 Tiger or a G4.

## Perl 5.34.3 for Tiger (older package): libraries only

`perl5-5.34-tiger-ppc.tar.gz` contains `lib/perl5/...` (including
`libperl.dylib`) but **not the `perl` program**, so on its own it does not
give you a working Perl. Use 5.44.0 above. The original notes follow.


## Overview
- **Version**: Perl 5.34.3 (released 2022)
- **Target**: powerpc-apple-darwin8
- **Source**: MacPorts
- **Size**: ~13MB compressed

## Features
- 26 major versions ahead of stock Tiger (5.8.6)
- Modern Perl with 2022-era features
- Unicode 13.0 support
- Improved regex engine
- try/catch syntax (experimental)

## Installation
```bash
cd /opt/local
sudo tar xzf perl5-5.34-tiger-ppc.tar.gz
```

## After Installation
- `/opt/local/bin/perl5.34` → Perl interpreter
- `/opt/local/lib/perl5/` → Perl libraries

## Usage
```bash
# Run script
/opt/local/bin/perl5.34 script.pl

# Or add to PATH
export PATH=/opt/local/bin:$PATH
perl5.34 --version
```

## Why Perl 5.34?
- Modern build systems require recent Perl
- Many configure scripts need Perl 5.10+
- Unicode handling vastly improved
- Security fixes not in 5.8.x

## Stock Tiger vs Modern
| Feature | Perl 5.8.6 (2005) | Perl 5.34.3 (2022) |
|---------|-------------------|-------------------|
| Unicode | 4.0 | 13.0 |
| Regex | Basic | Advanced |
| say() | No | Yes |
| state | No | Yes |
| try/catch | No | Experimental |
