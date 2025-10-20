#!/bin/bash

: "${PERF_DATA:=$1}"
: "${PERF_DATA:=perf.data}"

: "${ADDRS_HEADER_FORM:=$1}"
: "${ADDRS_HEADER_FORM:=addrs.txt}"

: "${POINT_DATA:=$2}"
: "${POINT_DATA:=tlb_misses.txt}"

: "${THRESH:=$4}"
: "${THRESH:=15}"

: "${PTHRESH:=$5}"
: "${PTHRESH:=500}"

perf mem report -s symbol_daddr,symbol_iaddr,dso_daddr,tlb,mem,dso \
  --stdio --pretty=raw -i "./${PERF_DATA}" |
  grep 'main_back' |
  awk '{print $4, $7, $8,$9}' |
  grep 'L2 miss' |
  grep 'anon' |
  awk '{print $1}' |
  python analyze.py "${THRESH}" "${POINT_DATA}" "${ADDRS_HEADER_FORM}" "${PTHRESH}"
