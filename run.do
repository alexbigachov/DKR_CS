vlib work

vlog DKR4501.v
vlog tb_DKR4501.v

vsim -novopt work.tb_DKR4501

add wave -radix binary /tb_DKR4501/*

run -all
