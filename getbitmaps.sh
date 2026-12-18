dic="Bitmap-dataset"

if [ -e ./Bitmap-dataset ]; then
	echo "Bitmap-dataset already exists"
else
	;
    # Please download the datasets manually from the following URL:
    # https://anonymous.4open.science/r/Bitmap-dataset/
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
for file in ${bitmaps[@]}
do
	if [ -e ./bm_15000000_$file ]; then
		echo "bitmap $file already exists"
	else
		if [ -e ./Bitmap-dataset/TPCH-10SF/10sf_${file}_bitmap.tar.gz ]; then
			tar -xf ./Bitmap-dataset/TPCH-10SF/10sf_${file}_bitmap.tar.gz
		else
			cat ./Bitmap-dataset/TPCH-10SF/10sf_${file}_bitmap/10sf_${file}_bitmap.tar.gz.parta* | tar -xzf -	
		fi
		echo "uncompress bitmap $file successfully"
	fi
done

