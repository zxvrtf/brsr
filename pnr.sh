#!/bin/bash

nextpnr-himbaechel --json top.json --write pnr.json \
  --device GW1N-LV1QN48C6/I5 \
  --vopt cst=src/looped_bidirectional_shift_register.cst \
  --freq 24

gowin_pack -d GW1N-1 -o pack.fs pnr.json
