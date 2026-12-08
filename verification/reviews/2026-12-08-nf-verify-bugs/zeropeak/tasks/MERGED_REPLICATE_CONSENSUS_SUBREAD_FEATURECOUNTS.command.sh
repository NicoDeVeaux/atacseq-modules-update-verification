# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash 15/ade41b  exit 0
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mRp.clN.saf \
    -s 0 \
    -o consensus_peaks.mRp.clN.featureCounts.tsv \
    SPT5_T0_REP1.mLb.clN.sorted.bam SPT5_T0_REP2.mLb.clN.sorted.bam SPT5_T15_REP1.mLb.clN.sorted.bam SPT5_T15_REP2.mLb.clN.sorted.bam
