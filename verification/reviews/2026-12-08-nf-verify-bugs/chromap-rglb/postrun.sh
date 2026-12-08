O=s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-chromap-rglb-3;c(){ aws s3 cp $O/$1 - 2>&1||nextflow fs cat $O/$1 2>&1;}
echo "### PROOF aws=$(command -v aws) NXF_VER=$NXF_VER"
echo "### PROOF chromap/merged_library/picard_metrics/RESEQ_REP1.mLb.mkD.sorted.MarkDuplicates.metrics.txt";c chromap/merged_library/picard_metrics/RESEQ_REP1.mLb.mkD.sorted.MarkDuplicates.metrics.txt|head -12
echo "### PROOF chromap/merged_library/picard_metrics/OTHER_REP1.mLb.mkD.sorted.MarkDuplicates.metrics.txt";c chromap/merged_library/picard_metrics/OTHER_REP1.mLb.mkD.sorted.MarkDuplicates.metrics.txt|head -12
true
