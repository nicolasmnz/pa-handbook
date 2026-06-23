.PHONY: dev build clean

# Detectar el directorio actual (funciona en Linux y macOS)
PWD_DIR = $(shell pwd)

# Imagen oficial de Typst (Ligera y rapida)
TYPST_IMG = ghcr.io/typst/typst:latest

# 1. ENTORNO DE DESARROLLO (Compilacion en tiempo real)
dev:
	@echo "Levantando entorno de Typst en Docker (Modo Watch)..."
	docker run --rm -it \
		-v $(PWD_DIR):/app \
		-w /app \
		$(TYPST_IMG) watch main.typ main.pdf

# 2. COMPILACION DE PRODUCCION (Para subir a Git o enviar a alumnos) 
build:
	@echo "Compilando version final del apunte..."
	docker run --rm \
		-v $(PWD_DIR):/app \
		-w /app \
		$(TYPST_IMG) compile main.typ apunte_final.pdf

# 3. LIMPIEZA DEL REPOSITORIO
clean:
	@echo "Limpiando archivos basura y ejecutables"
	find . -type f \( -name "*.out" -o -name "*.o" \) -delete
	@echo "Repositorio limpio."