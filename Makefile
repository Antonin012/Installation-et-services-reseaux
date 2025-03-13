prerequisites:
	@echo "🔍 Vérification du fonctionnement de Pandoc"
	@which pandoc > /dev/null || (echo "❌ Impossible de trouver la commande pandoc." ; exit 1)
	@pandoc --version | grep "pandoc" > /dev/null || (echo "❌ Pandoc semble mal installé." ; exit 1)

prerequisites-html: prerequisites
	@echo "✅ Toutes les dépendances HTML sont en place."

prerequisites-pdf: prerequisites
	@echo "🔍 Vérification des dépendances LaTeX"
	@which pdflatex > /dev/null || (echo "❌ pdflatex n'est pas installé. Installez 'texlive'." ; exit 1)
	@which xelatex > /dev/null || (echo "❌ XeLaTeX n'est pas installé. Installez 'texlive-xetex'." ; exit 1)
	@which biber > /dev/null || (echo "❌ Biber n'est pas installé. Installez 'biber'." ; exit 1)
	@echo "✅ Toutes les dépendances PDF sont en place."

clean:
	@echo "🧹 Suppression des fichiers générés"
	@rm -f dist/rapport.pdf dist/rapport.html && echo "✅ Suppression réussie" || echo "⏩ Aucun fichier à supprimer"

pdf: clean prerequisites-pdf
	@echo "📄 Génération de rapport.pdf"
	@pandoc --defaults=config.yaml -o dist/rapport.pdf --self-contained --standalone && echo "✅ Génération réussie" || (echo "❌ Erreur lors de la génération du PDF" ; exit 1)

html: prerequisites-html
	@echo "🌐 Génération de rapport.html"
	@pandoc --defaults=config.yaml -o dist/rapport.html --self-contained --standalone && echo "✅ Génération réussie" || (echo "❌ Erreur lors de la génération du HTML" ; exit 1)

all: clean pdf html