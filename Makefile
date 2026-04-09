# ==============================
# SELECT DESIGN (default)
# ==============================
file ?= add_signed

# ==============================
# DIRECTORIES
# ==============================
SRC_DIR = src
TB_DIR  = tb
SIM_DIR = sim

# ==============================
# FILES
# ==============================
SRC = $(SRC_DIR)/$(file).v
TB  = $(TB_DIR)/tb_$(file).v
OUT = $(SIM_DIR)/$(file).vvp

# ==============================
# PHONY TARGETS (IMPORTANT)
# ==============================
.PHONY: run compile clean wave

# ==============================
# SIMULATION
# ==============================

run: clean compile
	@echo "Running $(file)..."
	vvp $(OUT)

compile:
	@echo "Compiling $(file)..."
	iverilog -o $(OUT) $(SRC) $(TB)

# ==============================
# WAVEFORM
# ==============================

wave:
	gtkwave sim/out.vcd

# ==============================
# CLEAN
# ==============================

clean:
	rm -f sim/*.vvp sim/*.vcd

