#!/usr/bin/env bash
set -euo pipefail

dic="Bitmap-dataset"

if [ -d "./${dic}/TPCH-10SF" ]; then
	echo "${dic} already exists"
else
	echo "Error: ./${dic}/TPCH-10SF not found." >&2
	echo "Please download Bitmap-dataset (https://github.com/junchangwang/Bitmap-dataset) into ./${dic} first." >&2
	exit 1
fi

bitmaps=(
	"discount"
	"linestatus"
	"o_orderkey"
	"orderkey"
	"partkey"
	"quantity"
	"receiptdate"
	"returnflag"
	"shipdate"
	"shipinstruct"
	"shipmode"
	"suppkey"
)

for file in "${bitmaps[@]}"; do
	if [ -e "./bm_15000000_${file}" ]; then
		echo "bitmap ${file} already exists"
	elif [ -f "./${dic}/TPCH-10SF/10sf_${file}_bitmap.tar.gz" ]; then
		tar -xf "./${dic}/TPCH-10SF/10sf_${file}_bitmap.tar.gz"
		echo "uncompress bitmap ${file} successfully"
	elif compgen -G "./${dic}/TPCH-10SF/10sf_${file}_bitmap/10sf_${file}_bitmap.tar.gz.parta*" > /dev/null; then
		cat ./${dic}/TPCH-10SF/10sf_${file}_bitmap/10sf_${file}_bitmap.tar.gz.parta* | tar -xzf -
		echo "uncompress bitmap ${file} successfully"
	else
		echo "Error: archive for bitmap ${file} not found under ./${dic}/TPCH-10SF" >&2
		exit 1
	fi
done
