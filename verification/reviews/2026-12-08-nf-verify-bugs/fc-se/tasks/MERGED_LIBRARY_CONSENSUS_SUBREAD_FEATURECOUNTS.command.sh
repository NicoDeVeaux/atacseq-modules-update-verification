# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash 04/d4a4b0  exit 0
# All-single-end samplesheet; -p is still set.
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mLb.clN.saf \
    -s 0 \
    -o consensus_peaks.mLb.clN.featureCounts.tsv \
    OSMOTIC_STRESS_T100_SE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T100_SE_REP2.mLb.clN.sorted.bam OSMOTIC_STRESS_T150_SE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T150_SE_REP2.mLb.clN.sorted.bam
