O=s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-revctl-1
echo "### PROOF aws=$(command -v aws) NXF_VER=$NXF_VER"
B=${O#s3://}; B=${B%%/*}
for k in $(aws s3 ls --recursive $O/bwa/ | awk '{print $4}' | grep '/macs3/broad_peak/[^/]*_peaks\.\(broadPeak\|xls\)$'); do
  f=$(basename $k)
  case $f in
    *.broadPeak) echo "### PROOF peaks $f $(aws s3 cp s3://$B/$k - | wc -l)";;
    *.xls) echo "### PROOF xls $f"; aws s3 cp s3://$B/$k - | grep -i -e '^# Command line' -e '^# format' -e '^# control file' -e 'fragment' -e '^# d = ' | head -8;;
  esac
done
true
