# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash d9/5f6dc5  exit 0
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mRp.clN.saf \
    -s 0 \
    -o consensus_peaks.mRp.clN.featureCounts.tsv \
    OSMOTIC_STRESS_T0_PE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T0_PE_REP2.mLb.clN.sorted.bam OSMOTIC_STRESS_T100_SE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T100_SE_REP2.mLb.clN.sorted.bam
