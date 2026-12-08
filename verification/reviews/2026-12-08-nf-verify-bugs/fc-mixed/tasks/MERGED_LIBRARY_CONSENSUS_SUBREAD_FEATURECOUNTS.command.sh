# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash fc/8a9c4c  exit 0
# Mixed PE/SE samplesheet (nf-core test samplesheet): one -p call over PE and SE BAMs.
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mLb.clN.saf \
    -s 0 \
    -o consensus_peaks.mLb.clN.featureCounts.tsv \
    OSMOTIC_STRESS_T0_PE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T0_PE_REP2.mLb.clN.sorted.bam OSMOTIC_STRESS_T100_SE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T100_SE_REP2.mLb.clN.sorted.bam OSMOTIC_STRESS_T150_SE_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T15_PE_REP1.mLb.clN.sorted.bam
