#!/usr/bin/env nextflow

params.input     = "${projectDir}/assets/samplesheet.csv"
params.outdir    = 'results'
params.sleep     = 20
params.force_fail = false

process DEMUX {
    tag "$sample"
    container 'ubuntu:22.04'
    publishDir "${params.outdir}", mode: 'copy'

    input:
    tuple val(sample), val(row)

    output:
    tuple val(sample), path("${sample}.fastq.gz")

    script:
    """
    sleep ${params.sleep}
    if ${params.force_fail ? 'true' : 'false'}; then
        echo "Simulated DEMUX failure for ${sample}" >&2
        exit 1
    fi
    printf "stage=st-demux\\nsample=%s\\ntimestamp=%s\\n" "${sample}" "$(date -u +%FT%TZ)" > ${sample}.fastq.gz
    """
}

workflow {
    Channel
        .fromPath(params.input)
        .splitCsv(header: true)
        .map { row -> tuple(row.sample, row) }
        .set { samples }

    DEMUX(samples)
}
