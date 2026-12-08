# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (TREATED_A_REP1)  hash 9a/c48a93  exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAM \
    --name TREATED_A_REP1.mLb.clN \
    --treatment TREATED_A_REP1.mLb.clN.sorted.bam \
    --control INPUT_A_REP1.mLb.clN.sorted.bam
