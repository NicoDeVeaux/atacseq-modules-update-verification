# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (WT)  hash a2/f09cb6  exit 0
# Run atacproof-repctl-d2-2: WT_REP2's filtered-BAM sort delayed 120 s. WT_REP1 names INPUT_A.
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name WT.mRp.clN \
    --treatment WT.mRp.clN.sorted.bam \
    --control INPUT_A.mRp.clN.sorted.bam
