process BWA_MEM {

    publishDir "results/alignment", mode: 'copy'

    input:
    tuple path(read1), path(read2)
    path reference_files

    output:
    path "aligned.sam"

    script:
    """
    bwa mem test_reference.fa ${read1} ${read2} > aligned.sam
    """
}
