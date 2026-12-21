#!/bin/bash

data="./data"
orig_data="/usr/local/courses/ssilvestro/cs3423/Fall26/assign1/"

if [[ $# -eq 1 && "$1" == "--help" ]]; then
  echo "Usage: $0 [ [data] | <data> <orig_data> ]" 1>&2
  echo
  echo "       if only target [data] is specified, then original data
       comes from '$orig_data'" 1>&2
  echo
  echo "       if neither target <data> nor <orig_data> are specified,
       then target <data> equals './data/' and original data comes from
	'$orig_data'" 1>&2
  echo
  exit 1
fi

if [[ $# -eq 1 ]]; then
  data=$1
elif [[ $# -eq 2 ]]; then
  data=$1
  orig_data=$2
fi

if [[ ! -d $data ]]; then
  if ! mkdir "$data"; then
	  echo "ERROR: unable to create data directory '$data'" 1>&2
	  exit 1
  fi
fi
if [[ ! -d $orig_data ]]; then
  echo "ERROR: original data directory '$orig_data' does not exist" 1>&2
  exit 1
fi

echo "rm -rf \"$data\"..."
rm -rf "$data"

echo "cp -r \"$orig_data\" \"$data\"..."
cp -r "$orig_data" "$data"
[ -f "$data/resetdata.bash" ] && rm "$data/resetdata.bash"
[ -f "$data/strings.txt" ] && rm "$data/strings.txt"
