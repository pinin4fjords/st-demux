# st-demux

Stub Nextflow pipeline (demo): **Demultiplexing**. Reads a `sample`-column samplesheet,
waits briefly, and writes one `<sample>.fastq.gz` per row. Built only to exercise the
sample-tracker dashboard with real Seqera Platform runs - it does no real analysis.

```
nextflow run pinin4fjords/st-demux --input assets/samplesheet.csv --outdir results
```

Params: `--input` (CSV with header `sample`), `--outdir`, `--sleep` (seconds),
`--force_fail` (set true to make every task fail, for demoing the failed state).
