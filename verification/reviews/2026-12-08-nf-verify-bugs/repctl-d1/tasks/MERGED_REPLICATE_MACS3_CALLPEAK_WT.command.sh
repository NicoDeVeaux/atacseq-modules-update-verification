# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (WT)  hash 66/15e9ec  exit 0
# Run atacproof-repctl-d1-2: WT_REP1's filtered-BAM sort delayed 120 s. WT_REP2 names INPUT_B.
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name WT.mRp.clN \
    --treatment WT.mRp.clN.sorted.bam \
    --control INPUT_B.mRp.clN.sorted.bam
