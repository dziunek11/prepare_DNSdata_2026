#!/bin/bash

#git clone giter@quark.physics.fau.edu:sgrid
#cp ../MyConfig sgrid/
#cd sgrid/
#make git_clone
#cd ../

#echo ''
#echo 'Sgrid downladed'
#echo ''

curl -kLO https://raw.githubusercontent.com/gridaphobe/CRL/ET_2024_11/GetComponents
chmod a+x GetComponents
./GetComponents --root XXX MPA1.th
cd XXX
./simfactory/bin/sim setup-silent
./simfactory/bin/sim build -j24 --thornlist ../MPA1.th
