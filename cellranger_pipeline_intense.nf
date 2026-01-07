#!/usr/bin/env nextflow

nextflow.enable.dsl=2

// Parameters
params.cellranger_path = "/N/scratch/skacar/cellranger-9.0.1/cellranger"
params.output_id = "Dinesh_flex2_intense"
params.csv_file = "/N/slate/skacar/Dinesh_flex_slurm/Dinesh_flex_ILMN_2699/Dinesh_flex2.csv"
params.work_dir = "/N/scratch/skacar"
params.localcores = 32
params.localmem = 90

// Process definition
process CELLRANGER_MULTI {
    
    publishDir "${params.work_dir}", mode: 'copy'
    
    cpus params.localcores
    memory "${params.localmem}.GB"
    time '72.h'
    
    output:
    path "${params.output_id}", emit: results
    
    script:
    """
    ${params.cellranger_path} multi \
        --id=${params.output_id} \
        --csv=${params.csv_file} \
        --localcores=${params.localcores} \
        --localmem=${params.localmem}
    """
}

// Workflow
workflow {
    CELLRANGER_MULTI()
}
