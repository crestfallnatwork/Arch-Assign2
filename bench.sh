#!/bin/bash

miss=$(mktemp)
t=$(mktemp)
addrs=$(mktemp)

sudo perf mem record -e ldlat-loads ./main_back $1 >/dev/null
sudo chmod a+rw perf.data >/dev/null
for i in 10000 $(seq 80 -5 5); do
  THRESH=$i ./analyze.sh 2>/dev/null >$addrs
  perf stat -e dTLB-loads,dTLB-loads-misses -r 10 sh -c "./main_bench $1 < $addrs" \
    2> >(grep misses | awk '{print $4}' | tr -d '%' >"$miss") \
    > >(awk '{sum += $3; count++} END {if (count > 0) print sum / count}' >"$t")
  echo "$i $(cat $t) $(cat $miss)"
done

# spooky
rm $miss $t $addrs $perf_data
