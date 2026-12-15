
.PHONY: all FORCE

all: README.md

README.md: FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Projet Bash : deviner le nombre de fichiers du repertoire actuel." >> README.md
	@echo "" >> README.md
	@echo "## Informations sur le projet" >> README.md
	@echo "" >> README.md
	@echo "- Date et heure d'execution de make : $$(date)" >> README.md
	@echo "- Nombre de lignes de code : $$(wc -l < guessinggame.sh)" >> README.md

FORCE:
