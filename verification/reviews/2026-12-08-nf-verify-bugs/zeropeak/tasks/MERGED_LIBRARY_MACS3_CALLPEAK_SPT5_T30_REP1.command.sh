# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (SPT5_T30_REP1)  hash 0e/a5f7d5  exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name SPT5_T30_REP1.mLb.clN \
    --treatment SPT5_T30_REP1.mLb.clN.sorted.bam \
    --control SPT5_INPUT_REP1.mLb.clN.sorted.bam
