prerequisites:
	@echo "Vérification du fonctionnement de pandoc"
	@which pandoc > /dev/null || (echo "❌ Impossible de trouver la commande pandoc." ; exit 1)

prerequisites-pdflatex: prerequisites
	@echo "Vérification de la présence de pdflatex"
	@which pdflatex > /dev/null || (echo "❌ Impossible de trouver la commande pdflatex." ; exit 1)

clean:
	@echo "Suppression de rapport.pdf"
	@stat dist/rapport.pdf >/dev/null 2>&1 && rm dist/rapport.pdf && echo "✅ Suppression réussie" || echo "⏩ Suppression skip (fichier non existant)"
	@echo "Suppression de rapport.html"
	@stat dist/rapport.html > /dev/null 2>&1 && rm dist/rapport.html && echo "✅ Suppression réussie" || echo "⏩ Suppression skip (fichier non existant)"

pdf: prerequisites-pdflatex 
	@echo "Génération de rapport.pdf"
	@pandoc --defaults=config.yaml -o dist/rapport.pdf && echo "✅ Génération de rapport.pdf réussie"

html: prerequisites 
	@echo "Génération de rapport.html"
	@pandoc --defaults=config.yaml -o dist/rapport.html --self-contained --standalone && echo "✅ Génération de rapport.html réussie"

all: clean pdf html