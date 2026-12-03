#!/usr/bin/env bash

OUT_DIR="task110_result_"$(date +"%s%6N")
NUM_REDUCERS=2

yarn jar /opt/cloudera/parcels/CDH/lib/hadoop-mapreduce/hadoop-streaming.jar \
  -D mapreduce.job.name=task110 \
  -D "mapreduce.job.reduces=${NUM_REDUCERS}" \
  -files map_110.py,reduce_110.py \
  -mapper 'python3 map_110.py' \
  -reducer 'python3 reduce_110.py' \
  -input /data/ids \
  -output "$OUT_DIR" > /dev/null &&

# Checking result
hdfs dfs -cat "${OUT_DIR}/part-*" | head -n 50 | cut -f1
