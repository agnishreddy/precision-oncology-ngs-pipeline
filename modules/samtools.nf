process SAMTOOLS_SORT {

    publishDir "results/alignment", mode: 'copy'

    input:
    path sam_file

    output:
    path "aligned.sorted.bam"

    script:
    """
    samtools view -bS ${sam_file} | \
    samtools sort -o aligned.sorted.bam
    """
}

process SAMTOOLS_INDEX {

    publishDir "results/alignment", mode: 'copy'

    input:
    path bam_file

    output:
    path "*.bai"

    script:
    """
    samtools index ${bam_file}
    """
}
