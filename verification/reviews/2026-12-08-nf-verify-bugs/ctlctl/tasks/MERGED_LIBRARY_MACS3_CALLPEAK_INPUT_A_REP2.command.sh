# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (INPUT_A_REP2)  hash 5f/494ae0  exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name INPUT_A_REP2.mLb.clN \
    --treatment INPUT_A_REP2.mLb.clN.sorted.bam \
    --control OTHER_REP2.mLb.clN.sorted.bam
