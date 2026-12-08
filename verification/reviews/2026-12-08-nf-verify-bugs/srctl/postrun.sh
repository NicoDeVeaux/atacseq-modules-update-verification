O=s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-srctl-3;c(){ aws s3 cp $O/$1 - 2>&1||nextflow fs cat $O/$1 2>&1;}
echo "### PROOF aws=$(command -v aws) NXF_VER=$NXF_VER"
c pipeline_info/nf_core_atacseq_software_mqc_versions.yml>/tmp/v;echo "### PROOF versions lines=$(wc -l</tmp/v) wf=$(grep -c ^Workflow: /tmp/v)";grep -n -i -A2 'workflow:\|nextflow:' /tmp/v|head;tail -4 /tmp/v
echo "### PROOF bwa/merged_library/samtools_stats/INPUT_A_REP1.mLb.clN.sorted.bam.flagstat";c bwa/merged_library/samtools_stats/INPUT_A_REP1.mLb.clN.sorted.bam.flagstat|head -20
echo "### PROOF bwa/merged_library/samtools_stats/TREATED_A_REP1.mLb.clN.sorted.bam.flagstat";c bwa/merged_library/samtools_stats/TREATED_A_REP1.mLb.clN.sorted.bam.flagstat|head -20
true
