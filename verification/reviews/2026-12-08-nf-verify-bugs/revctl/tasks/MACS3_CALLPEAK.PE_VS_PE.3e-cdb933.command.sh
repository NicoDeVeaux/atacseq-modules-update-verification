# MERGED_REPLICATE MACS3_CALLPEAK (PE_VS_PE), work 3e-cdb933, exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name PE_VS_PE.mRp.clN \
    --treatment PE_VS_PE.mRp.clN.sorted.bam \
    --control PE_CTL.mRp.clN.sorted.bam
