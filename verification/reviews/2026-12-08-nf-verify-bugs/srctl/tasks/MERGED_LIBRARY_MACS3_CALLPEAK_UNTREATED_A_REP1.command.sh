# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CALL_ANNOTATE_PEAKS:MACS3_CALLPEAK (UNTREATED_A_REP1)  hash ad/8f917a  exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name UNTREATED_A_REP1.mLb.clN \
    --treatment UNTREATED_A_REP1.mLb.clN.sorted.bam \
    --control INPUT_A_REP1.mLb.clN.sorted.bam
