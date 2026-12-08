O=s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-zeropeak-2;c(){ aws s3 cp $O/$1 - 2>&1||nextflow fs cat $O/$1 2>&1;}
echo "### PROOF aws=$(command -v aws) NXF_VER=$NXF_VER"
echo "### PROOF bwa/merged_library/macs3/broad_peak/consensus/consensus_peaks.mLb.clN.featureCounts.txt.summary";c bwa/merged_library/macs3/broad_peak/consensus/consensus_peaks.mLb.clN.featureCounts.txt.summary|head -16
echo "### PROOF bwa/merged_replicate/macs3/broad_peak/consensus/consensus_peaks.mRp.clN.featureCounts.txt.summary";c bwa/merged_replicate/macs3/broad_peak/consensus/consensus_peaks.mRp.clN.featureCounts.txt.summary|head -16
true
