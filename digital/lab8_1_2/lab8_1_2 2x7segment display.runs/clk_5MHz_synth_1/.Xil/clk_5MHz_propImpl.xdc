set_property SRC_FILE_INFO {cfile:{c:/xup/digital/lab7_1_4/lab_8_1_2/lab_8_1_2 2x7segment display/lab_8_1_2 2x7segment display.gen/sources_1/ip/clk_5MHz/clk_5MHz.xdc} rfile:{../../../lab_8_1_2 2x7segment display.gen/sources_1/ip/clk_5MHz/clk_5MHz.xdc} id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.100
