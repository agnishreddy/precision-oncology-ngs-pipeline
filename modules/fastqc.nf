process FASTQC {

    publishDir "results/fastqc", mode: 'copy'

    input:
    path read

    output:
    path "*_fastqc.html"
    path "*_fastqc.zip"

    script:
    """
    fastqc ${read}
    """
}
