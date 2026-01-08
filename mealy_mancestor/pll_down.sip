set_global_assignment -entity "pll_down" -library "lib_pll_down" -name IP_TOOL_NAME "altera_pll"
set_global_assignment -entity "pll_down" -library "lib_pll_down" -name IP_TOOL_VERSION "24.1"
set_global_assignment -entity "pll_down" -library "lib_pll_down" -name IP_TOOL_ENV "mwpim"
set_global_assignment -library "lib_pll_down" -name SPD_FILE [file join $::quartus(sip_path) "pll_down.spd"]

set_global_assignment -library "lib_pll_down" -name MISC_FILE [file join $::quartus(sip_path) "pll_down_sim/pll_down.vo"]
