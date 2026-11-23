# ============================================================
#  TP2 — Matrices pleines en C
#  Makefile simple pour compiler les 5 exercices
# ============================================================

CC      = gcc
CFLAGS  = -Wall -Wextra -O2 -std=c11
LDFLAGS = -lm

SRC_DIR = src
BIN_DIR = bin

EXOS    = exo1 exo2 exo3 exo4 exo5

# --- Cibles principales -------------------------------------
.PHONY: all clean help $(EXOS)

all: $(EXOS)
	@echo "✅  Tous les exercices compilés dans $(BIN_DIR)/"

# Chaque exo dépend de son source
$(EXOS): %: $(SRC_DIR)/%.c | $(BIN_DIR)
	$(CC) $(CFLAGS) $< -o $(BIN_DIR)/$@ $(LDFLAGS)
	@echo "  → $(BIN_DIR)/$@"

# Crée le dossier bin/ si absent
$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# --- Nettoyage ----------------------------------------------
clean:
	rm -rf $(BIN_DIR)
	@echo "🧹  Dossier $(BIN_DIR)/ supprimé"

# --- Aide ---------------------------------------------------
help:
	@echo "Cibles disponibles :"
	@echo "  make            → compile tous les exos dans bin/"
	@echo "  make exo4       → compile uniquement exo4"
	@echo "  make clean      → supprime bin/"
	@echo "  make help       → affiche cette aide"
	@echo ""
	@echo "Exécution : ./bin/exo4"
