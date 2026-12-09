# MERGED_REPLICATE MACS3_CALLPEAK (PE_VS_SE), work 70-c2e961, exit 0
macs3 \
    callpeak \
    --keep-dup all --nomodel --broad --broad-cutoff 0.1 \
    --gsize 11624332 \
    --format BAMPE \
    --name PE_VS_SE.mRp.clN \
    --treatment PE_VS_SE.mRp.clN.sorted.bam \
    --control SE_CTL.mRp.clN.sorted.bam
