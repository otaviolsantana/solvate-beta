#!/usr/bin/env bash

# Load with: source /path/to/TKMOL/solvate.tkmol

export TKMOL_DIR_HOME="${TKMOL_DIR_HOME:-${TKMOL_HOME_DIR:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)}}" ; TKMOL_DIR_HOME="${TKMOL_DIR_HOME%/}"
export TKMOL_DIR_EXEC="${TKMOL_DIR_EXEC:-${TKMOL_DIR_HOME}/alpha}"
export TKMOL_DIR_CCDS="${TKMOL_DIR_CCDS:-${TKMOL_DIR_DATA}/ccd}"
export TKMOL_DIR_DATA="${TKMOL_DIR_DATA:-${TKMOL_DATA_DIR:-${TKMOL_DIR_HOME}/share}}"

# Individual data files; explicit command-line paths take priority.

export TKMOL_CCD_FILE="${TKMOL_CCD_FILE:-${TKMOL_DIR_DATA}/tkccd.dat}"
export TKMOL_PKA_FILE="${TKMOL_PKA_FILE:-${TKMOL_DIR_DATA}/tkpka.dat}"
export TKMOL_SLV_FILE="${TKMOL_SLV_FILE:-${TKMOL_DIR_DATA}/tkalpb_gfnff.dat}"
export TKMOL_XFF_FILE="${TKMOL_XFF_FILE:-${TKMOL_DIR_DATA}/tkxff.dat}"

# Paths to module executables; this mapping is also used by build.sh.

export TKMOL_MOL_EXEC="${TKMOL_MOL_EXEC:-${TKMOL_DIR_EXEC}/tkmol}"
export TKMOL_BIO_EXEC="${TKMOL_BIO_EXEC:-${TKMOL_DIR_EXEC}/tkbio}"
export TKMOL_CCD_EXEC="${TKMOL_CCD_EXEC:-${TKMOL_DIR_EXEC}/tkccd}"
export TKMOL_CHK_EXEC="${TKMOL_CHK_EXEC:-${TKMOL_DIR_EXEC}/tkchk}"
export TKMOL_CHR_EXEC="${TKMOL_CHR_EXEC:-${TKMOL_DIR_EXEC}/tkchr}"
export TKMOL_EVL_EXEC="${TKMOL_EVL_EXEC:-${TKMOL_DIR_EXEC}/tkevl}"
export TKMOL_GFF_EXEC="${TKMOL_GFF_EXEC:-${TKMOL_DIR_EXEC}/tkgff}"
export TKMOL_MRG_EXEC="${TKMOL_MRG_EXEC:-${TKMOL_DIR_EXEC}/tkmrg}"
export TKMOL_TOP_EXEC="${TKMOL_TOP_EXEC:-${TKMOL_DIR_EXEC}/tktop}"
export TKMOL_UDB_EXEC="${TKMOL_UDB_EXEC:-${TKMOL_DIR_EXEC}/tkudb}"
export TKMOL_XFF_EXEC="${TKMOL_XFF_EXEC:-${TKMOL_DIR_EXEC}/tkxff}"
export TKMOL_MCA_EXEC="${TKMOL_MCA_EXEC:-${TKMOL_DIR_EXEC}/tkmca}"
export TKMOL_FRQ_EXEC="${TKMOL_FRQ_EXEC:-${TKMOL_DIR_EXEC}/tkfrq}"
export TKMOL_XTB_EXEC="${TKMOL_XTB_EXEC:-${TKMOL_DIR_EXEC}/tkxtb}"

# Developer charge-matrix backend: auto | dense | packed | blocks

export TKMOL_MAT_MODE="${TKMOL_MAT_MODE:-auto}"

# Updating PATH variable

case ":${PATH}:" in
   *":${TKMOL_DIR_EXEC}:"*) ;;
   *) export PATH="${PATH}:${TKMOL_DIR_EXEC}" ;;
esac

# RECURSO TEMPORARIO DEV: termos do solvente para parametrizacao e validacao.
# Vazio por padrao. Use nomes de tres letras, minusculos, separados por espacos.
# sas : energia de superficie acessivel ao solvente (area x tensao por elemento).
# hbd : correcao de ligacao de hidrogenio, acoplada ao solver EEQ de cargas.
#       Calcula a superficie necessaria mesmo quando sas estiver desativado.
# shf : deslocamento empirico da energia, especifico do solvente na tabela.
# std : correcao gas ideal 1 bar -> solucao 1 mol/L, a 298.15 K.
# Atua somente com -alpb/-svt; -sas/-hbd/-shf/-std na CLI acrescentam termos.
# Nomes desconhecidos geram erro. O .out registra termos ativos e sua origem.
# Exemplo: export TKMOL_DEV_TERMS="sas hbd shf"
# Apenas polar: TKMOL_DEV_TERMS="" tkxff molecule.pdb -alpb -svt water
# Remover este recurso DEV apos a validacao, preservando os termos fisicos.

export TKMOL_DEV_TERMS="${TKMOL_DEV_TERMS:-}"

# Limite de memoria estimada para a Hessiana analitica densa, em MiB.
# Exceder o limite gera mensagem explicita, sem trocar para diferencas finitas.
# Ajuste conforme a memoria disponivel e os graus de liberdade selecionados.

export TKMOL_HES_MEMB="${TKMOL_HES_MEMB:-512}"

# Executavel de sobreposicao estrutural e RMSD.

export TKMOL_LAP_EXEC="${TKMOL_LAP_EXEC:-${TKMOL_DIR_EXEC}/tklap}"
