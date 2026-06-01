
DIRETORIO="/home/alunos"
RELATORIO="relatorio_organizacao.txt"

echo "Iniciando organização dos arquivos em $DIRETORIO..."

mkdir -p "$DIRETORIO/documentos"
mkdir -p "$DIRETORIO/imagens"
mkdir -p "$DIRETORIO/videos"
mkdir -p "$DIRETORIO/outros"

documentos=0
imagens=0
videos=0
outros=0
tmp_removidos=0
contador=0

for arquivo in "$DIRETORIO"/*; do
    if [ -f "$arquivo" ]; then
        contador=$((contador + 1))
        
        if [ $((contador % 100)) -eq 0 ]; then
            echo "Processados $contador arquivos..."
        fi

        extensao="${arquivo##*.}"
        nome=$(basename "$arquivo")

        case "$extensao" in
            txt|pdf|doc|docx|xls|xlsx)
                mv "$arquivo" "$DIRETORIO/documentos/" 2>/dev/null
                documentos=$((documentos + 1))
                ;;
            jpg|jpeg|png|gif|bmp)
                mv "$arquivo" "$DIRETORIO/imagens/" 2>/dev/null
                imagens=$((imagens + 1))
                ;;
            mp4|avi|mkv|mov)
                mv "$arquivo" "$DIRETORIO/videos/" 2>/dev/null
                videos=$((videos + 1))
                ;;
            tmp)
                rm -f "$arquivo"
                tmp_removidos=$((tmp_removidos + 1))
                ;;
            *)
                mv "$arquivo" "$DIRETORIO/outros/" 2>/dev/null
                outros=$((outros + 1))
                ;;
        esac
    fi
done

cat > "$RELATORIO" << EOF
RELATÓRIO DE ORGANIZAÇÃO DE ARQUIVOS
Data: $(date '+%d/%m/%Y %H:%M:%S')

Arquivos processados:
- Documentos: $documentos
- Imagens: $imagens
- Vídeos: $videos
- Outros: $outros
- Temporários removidos: $tmp_removidos

Total de arquivos movidos: $((documentos + imagens + videos + outros))
Espaço liberado: arquivos .tmp removidos
EOF

echo "Organização concluída!"
echo "Relatório gerado em $RELATORIO"
echo "Documentos: $documentos | Imagens: $imagens | Vídeos: $videos | Outros: $outros | .tmp removidos: $tmp_removidos"
