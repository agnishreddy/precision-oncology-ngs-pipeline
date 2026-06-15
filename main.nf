nextflow.enable.dsl=2

include { FASTQC } from './modules/fastqc'
include { BWA_MEM } from './modules/bwa'
include { SAMTOOLS_SORT; SAMTOOLS_INDEX } from './modules/samtools'

workflow {

    reads_ch = Channel.of(
        tuple(
            file("data/test/R1.fq"),
            file("data/test/R2.fq")
        )
    )

    reference_ch = Channel.of(
        [
            file("data/reference/test_reference.fa"),
            file("data/reference/test_reference.fa.amb"),
            file("data/reference/test_reference.fa.ann"),
            file("data/reference/test_reference.fa.bwt"),
            file("data/reference/test_reference.fa.pac"),
            file("data/reference/test_reference.fa.sa")
        ]
    )

    FASTQC(
        Channel.fromPath("data/test/*.fq")
    )

    sam_ch = BWA_MEM(
        reads_ch,
        reference_ch
    )

    bam_ch = SAMTOOLS_SORT(
        sam_ch
    )

    SAMTOOLS_INDEX(
        bam_ch
    )
}
