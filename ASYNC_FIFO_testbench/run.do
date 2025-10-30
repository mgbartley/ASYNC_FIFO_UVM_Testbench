
vlog -f /home/salby/Myshare/Myshare/Alpinum_Consulting/Inputs/fifo/implementation/design_src_files.f
vlog -f src_files.f

vsim +UVM_VERBOSITY=UVM_LOW -voptargs=+acc work.ASYNC_FIFO_top -classdebug -uvmcontrol=all -cover

add wave -expand -group Interface /ASYNC_FIFO_top/myvinf/*
add wave -noupdate -expand -group DUT /ASYNC_FIFO_top/DUT/*

run -all
