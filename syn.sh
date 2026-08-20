#!/bin/sh

yosys -p "synth_gowin -json top.json" src/looped_bidirectional_shift_register.v
