# Precision Oncology NGS Pipeline

A modular Nextflow DSL2 workflow for NGS quality control, sequence alignment, BAM processing, and downstream variant analysis.

## Overview

This project is being developed as a production-style bioinformatics workflow demonstrating:

* Nextflow DSL2
* Workflow modularization
* FastQC quality control
* BWA-MEM alignment
* SAMtools processing
* Variant calling integration (planned)
* Precision oncology workflow architecture

## Current Pipeline

FASTQ
→ FastQC
→ BWA-MEM
→ SAMtools Sort
→ SAMtools Index

## Project Structure

precision_oncology_pipeline/

├── modules/
│   ├── fastqc.nf
│   ├── bwa.nf
│   └── samtools.nf
│
├── data/
├── results/
├── conf/
├── assets/
├── main.nf
└── nextflow.config

## Requirements

* Ubuntu / WSL2
* Java 21 LTS
* Nextflow 26+
* FastQC
* BWA
* SAMtools
* BCFtools (planned)

## Installation

git clone <repository_url>

cd precision_oncology_pipeline

## Run

nextflow run main.nf

## Current Outputs

* FastQC reports
* SAM alignment files
* Sorted BAM files
* BAM index files

## Roadmap

### v0.1.0

* FastQC
* BWA-MEM
* SAMtools Sort
* SAMtools Index

### v0.2.0

* BCFtools Variant Calling
* VCF Generation

### v0.3.0

* MultiQC Integration

### v0.4.0

* Real Reference Genome Support
* Real NGS Dataset Validation

### v1.0.0

* Precision Oncology Variant Analysis
* Clinical Annotation
* ClinVar Integration
* Actionable Variant Reporting

## Author

Built as part of a precision oncology and bioinformatics workflow engineering portfolio project.
