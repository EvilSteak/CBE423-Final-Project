#!/bin/bash

module load vasp/6.5.1

declare -A ELEMENTS
ELEMENTS["CsPbI3"]="Cs Pb I"
ELEMENTS["CsPbBr3"]="Cs Pb Br"
ELEMENTS["CsPbCl3"]="Cs Pb Cl"
ELEMENTS["CsSnI3"]="Cs Sn I"
ELEMENTS["Cs2AgBiBr6"]="Cs Ag Bi Br"
ELEMENTS["Cs2AgInCl6"]="Cs Ag In Cl"

POTCAR_DIR="/home/CBE423/software/vasp/vasp_potcars/potpaw_PBE"

for name in "${!ELEMENTS[@]}"; do
    for calc_type in static nscf; do
        dir="vasp/$name/$calc_type"

        if [ ! -d "$dir" ]; then
            echo "Directory not found: $dir — skipping"
            continue
        fi

        potcar_paths=""
        for el in ${ELEMENTS[$name]}; do
            if [ -f "$POTCAR_DIR/$el/POTCAR" ]; then
                potcar_paths="$potcar_paths $POTCAR_DIR/$el/POTCAR"
            elif [ -f "$POTCAR_DIR/${el}_pv/POTCAR" ]; then
                potcar_paths="$potcar_paths $POTCAR_DIR/${el}_pv/POTCAR"
            elif [ -f "$POTCAR_DIR/${el}_sv/POTCAR" ]; then
                potcar_paths="$potcar_paths $POTCAR_DIR/${el}_sv/POTCAR"
            else
                echo "WARNING: No POTCAR found for $el in $name/$calc_type"
            fi
        done

        cat $potcar_paths > "$dir/POTCAR"
        echo "POTCAR written: $name/$calc_type"
    done
done