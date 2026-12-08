# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (INPUT_A)  hash 0d/23cbbe  exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name INPUT_A.mRp.clN \
    --treatment INPUT_A.mRp.clN.sorted.bam \
    --control OTHER.mRp.clN.sorted.bam
