#!/usr/bin/env bash

OUT_DIR="task113_result_"$(date +"%s%6N")
SORTED_DIR="${OUT_DIR}_sorted"
NUM_REDUCERS=2

yarn jar /opt/cloudera/parcels/CDH/lib/hadoop-mapreduce/hadoop-streaming.jar \
  -D mapreduce.job.name=task113 \
  -D "mapreduce.job.reduces=${NUM_REDUCERS}" \
  -files map_113.py,reduce_113.py \
  -mapper 'python3 map_113.py' \
  -reducer 'python3 reduce_113.py' \
  -input /data/wiki/en_articles \
  -output "$OUT_DIR" > /dev/null &&

yarn jar /opt/cloudera/parcels/CDH/lib/hadoop-mapreduce/hadoop-streaming.jar \
  -D stream.num.map.output.key.fields=2 \
  -D mapreduce.job.reduces=1 \
  -D mapreduce.job.output.key.comparator.class=org.apache.hadoop.mapreduce.lib.partition.KeyFieldBasedComparator \
  -D mapreduce.partition.keycomparator.options='-k2,2nr -k1' \
  -mapper cat \
  -reducer cat \
  -input "$OUT_DIR" \
  -output "$SORTED_DIR" > /dev/null &&

# Checking result
hdfs dfs -cat "${SORTED_DIR}/part-00000" | head -n 10
