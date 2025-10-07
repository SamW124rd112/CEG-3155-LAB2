
# GHDL Docs
# https://ghdl.github.io/ghdl/index.html

# List of all files in the project
DEPS = ./tb_nBitAddSubUnit.vhd ./nBitAddSubUnit.vhd ./oneBitAddSubUnit.vhd
#DEPS = ./tb_oneBitAddSubUnit.vhd ./oneBitAddSubUnit.vhd
# Entrypoint entity, which is what gets run
E_ENTITY = tb_nBitAddSubUnit
#E_ENTITY = tb_oneBitAddSubUnit
# Compiler path
GHDL = ghdl
# Compiler flags
C_FLAGS = 
# Wave file (open with something like gtkwave)
WAVE_F = wave.vcd
# Addotional runtime lags
R_FLAGS = 

default:
	@$(GHDL) -a $(C_FLAGS) $(DEPS) # Analyzing the files
	@$(GHDL) -e $(E_ENTITY)  # elaborate the entrypoint entity
	@$(GHDL) -r $(E_ENTITY) --stop-time=1us --vcd=$(WAVE_F) $(R_FLAGS) # run the entity

clean:
	@rm -f $(WAVE_F)
	@rm -f work-obj93.cf
