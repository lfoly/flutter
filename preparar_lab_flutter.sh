#!/bin/bash

# ============================================================
# Preparação do ambiente Flutter + Firebase CLI
# Linux
#
# IMPORTANTE:
# - Não utiliza sudo
# - Instala NVM/Node/Firebase no diretório do usuário
# - Pode ser executado mais de uma vez
# ============================================================

set -u

NVM_VERSION="v0.40.3"
NODE_VERSION="22"

OK=0
WARN=0
ERRO=0

echo
echo "============================================================"
echo "     PREPARAÇÃO DO AMBIENTE FLUTTER + FIREBASE"
echo "============================================================"
echo
echo "Usuário: $USER"
echo "Home   : $HOME"
echo

# ------------------------------------------------------------
# Funções
# ------------------------------------------------------------

ok() {
    echo "  [OK] $1"
    OK=$((OK + 1))
}

warn() {
    echo "  [AVISO] $1"
    WARN=$((WARN + 1))
}

erro() {
    echo "  [ERRO] $1"
    ERRO=$((ERRO + 1))
}

# ------------------------------------------------------------
# 1. CURL
# ------------------------------------------------------------

echo "------------------------------------------------------------"
echo "1. Verificando curl"
echo "------------------------------------------------------------"

if command -v curl >/dev/null 2>&1; then
    ok "curl encontrado: $(command -v curl)"
else
    erro "curl não está instalado."
    echo
    echo "Solicite ao administrador a instalação do curl."
fi

# ------------------------------------------------------------
# 2. GIT
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "2. Verificando Git"
echo "------------------------------------------------------------"

if command -v git >/dev/null 2>&1; then
    ok "Git: $(git --version)"
else
    erro "Git não está instalado."
    echo "Solicite ao administrador a instalação do Git."
fi

# ------------------------------------------------------------
# 3. FLUTTER
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "3. Verificando Flutter"
echo "------------------------------------------------------------"

if command -v flutter >/dev/null 2>&1; then

    FLUTTER_VERSION=$(flutter --version 2>/dev/null | head -n 1)

    ok "Flutter encontrado: $FLUTTER_VERSION"

else

    erro "Flutter não foi encontrado no PATH."
    echo "O Flutter precisa ser instalado/configurado pelo administrador."

fi

# ------------------------------------------------------------
# 4. CHROME
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "4. Verificando Google Chrome"
echo "------------------------------------------------------------"

CHROME=""

if command -v google-chrome >/dev/null 2>&1; then
    CHROME="google-chrome"
elif command -v google-chrome-stable >/dev/null 2>&1; then
    CHROME="google-chrome-stable"
elif command -v chromium >/dev/null 2>&1; then
    CHROME="chromium"
elif command -v chromium-browser >/dev/null 2>&1; then
    CHROME="chromium-browser"
fi

if [ -n "$CHROME" ]; then
    CHROME_VERSION=$($CHROME --version 2>/dev/null)
    ok "Navegador encontrado: $CHROME_VERSION"
else
    warn "Chrome/Chromium não foi encontrado."
fi

# ------------------------------------------------------------
# 5. NVM
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "5. Verificando NVM"
echo "------------------------------------------------------------"

export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then

    source "$NVM_DIR/nvm.sh"

    if command -v nvm >/dev/null 2>&1; then
        ok "NVM encontrado: $(nvm --version)"
    else
        erro "A pasta do NVM existe, mas o comando não está disponível."
    fi

else

    if ! command -v curl >/dev/null 2>&1; then

        erro "Não é possível instalar NVM porque curl não está disponível."

    else

        echo "NVM não encontrado."
        echo "Instalando NVM $NVM_VERSION..."

        curl -o- \
            "https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh" \
            | bash

        export NVM_DIR="$HOME/.nvm"

        if [ -s "$NVM_DIR/nvm.sh" ]; then

            source "$NVM_DIR/nvm.sh"

            if command -v nvm >/dev/null 2>&1; then
                ok "NVM instalado: $(nvm --version)"
            else
                erro "NVM foi instalado, mas não pôde ser carregado."
            fi

        else

            erro "Falha na instalação do NVM."

        fi

    fi

fi

# ------------------------------------------------------------
# 6. NODE.JS 22
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "6. Verificando Node.js"
echo "------------------------------------------------------------"

if command -v nvm >/dev/null 2>&1; then

    if nvm ls "$NODE_VERSION" >/dev/null 2>&1; then

        echo "Node.js $NODE_VERSION já está instalado."

    else

        echo "Instalando Node.js $NODE_VERSION..."
        nvm install "$NODE_VERSION"

    fi

    nvm alias default "$NODE_VERSION" >/dev/null 2>&1
    nvm use "$NODE_VERSION" >/dev/null 2>&1

    if command -v node >/dev/null 2>&1; then

        NODE_CURRENT=$(node --version)
        NPM_CURRENT=$(npm --version)

        ok "Node.js: $NODE_CURRENT"
        ok "npm: $NPM_CURRENT"

    else

        erro "Node.js não está disponível."

    fi

else

    erro "NVM não está disponível. Node.js não foi configurado."

fi

# ------------------------------------------------------------
# 7. FIREBASE CLI
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "7. Verificando Firebase CLI"
echo "------------------------------------------------------------"

if command -v npm >/dev/null 2>&1; then

    if command -v firebase >/dev/null 2>&1; then

        FIREBASE_VERSION=$(firebase --version 2>/dev/null)

        echo "Firebase CLI já instalado: $FIREBASE_VERSION"
        echo "Atualizando..."

    else

        echo "Firebase CLI não encontrado."
        echo "Instalando firebase-tools..."

    fi

    if npm install -g firebase-tools; then

        if command -v firebase >/dev/null 2>&1; then

            FIREBASE_VERSION=$(firebase --version 2>/dev/null)
            FIREBASE_PATH=$(command -v firebase)

            ok "Firebase CLI: $FIREBASE_VERSION"
            ok "Localização: $FIREBASE_PATH"

        else

            erro "Firebase CLI foi instalado, mas não está no PATH."

        fi

    else

        erro "Não foi possível instalar o Firebase CLI."

    fi

else

    erro "npm não está disponível. Firebase CLI não foi instalado."

fi

# ------------------------------------------------------------
# ------------------------------------------------------------
# 8. FLUTTERFIRE CLI
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "8. Verificando FlutterFire CLI"
echo "------------------------------------------------------------"

# O Dart instala executáveis globais em ~/.pub-cache/bin.
DART_PUB_BIN="$HOME/.pub-cache/bin"

if command -v dart >/dev/null 2>&1; then

    # Disponibilizar o diretório nesta execução do script.
    case ":$PATH:" in
        *":$DART_PUB_BIN:"*) ;;
        *) export PATH="$DART_PUB_BIN:$PATH" ;;
    esac

    echo "Instalando/atualizando flutterfire_cli..."

    if dart pub global activate flutterfire_cli; then

        if [ -x "$DART_PUB_BIN/flutterfire" ]; then
            FLUTTERFIRE_VERSION=$("$DART_PUB_BIN/flutterfire" --version 2>/dev/null | head -n 1)
            ok "FlutterFire CLI: $FLUTTERFIRE_VERSION"
            ok "Localização: $DART_PUB_BIN/flutterfire"
        else
            erro "FlutterFire CLI foi instalado, mas o executável não foi encontrado."
        fi

    else

        erro "Não foi possível instalar o FlutterFire CLI."

    fi

else

    erro "Dart não está disponível. FlutterFire CLI não foi instalado."

fi

# ------------------------------------------------------------
# 9. GARANTIR NVM E DART PUB NO .bashrc
# ------------------------------------------------------------

echo
echo "------------------------------------------------------------"
echo "9. Configurando PATH permanente"
echo "------------------------------------------------------------"

BASHRC="$HOME/.bashrc"
NVM_BLOCK_START="# >>> NVM - Flutter/Firebase >>>"

if [ -f "$BASHRC" ]; then

    if grep -q "$NVM_BLOCK_START" "$BASHRC"; then

        if ! grep -q 'export PATH="$HOME/.pub-cache/bin:$PATH"' "$BASHRC"; then
            cat >> "$BASHRC" <<'EOF'

# FlutterFire CLI / Dart global executables
export PATH="$HOME/.pub-cache/bin:$PATH"
EOF
            ok "Dart Pub Cache adicionado ao ~/.bashrc"
        else
            ok "Dart Pub Cache já está configurado no ~/.bashrc"
        fi

    else

        cat >> "$BASHRC" <<'EOF'

# >>> NVM - Flutter/Firebase >>>
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# FlutterFire CLI / Dart global executables
export PATH="$HOME/.pub-cache/bin:$PATH"
# <<< NVM - Flutter/Firebase <<<
EOF

        ok "NVM e Dart Pub Cache configurados no ~/.bashrc"

    fi

else

    warn "~/.bashrc não foi encontrado."

fi

# 10. VERIFICAÇÃO FINAL
# ------------------------------------------------------------

echo
echo
echo "============================================================"
echo "                 RELATÓRIO FINAL"
echo "============================================================"
echo

echo "Flutter:"
if command -v flutter >/dev/null 2>&1; then
    flutter --version 2>/dev/null | head -n 1
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "Git:"
if command -v git >/dev/null 2>&1; then
    git --version
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "Node.js:"
if command -v node >/dev/null 2>&1; then
    node --version
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "npm:"
if command -v npm >/dev/null 2>&1; then
    npm --version
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "Firebase CLI:"
if command -v firebase >/dev/null 2>&1; then
    firebase --version
    echo "Localização: $(command -v firebase)"
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "NVM:"
if command -v nvm >/dev/null 2>&1; then
    nvm --version
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "FlutterFire CLI:"
if command -v flutterfire >/dev/null 2>&1; then
    flutterfire --version
    echo "Localização: $(command -v flutterfire)"
elif [ -x "$HOME/.pub-cache/bin/flutterfire" ]; then
    "$HOME/.pub-cache/bin/flutterfire" --version
    echo "Localização: $HOME/.pub-cache/bin/flutterfire"
else
    echo "  NÃO ENCONTRADO"
fi

echo
echo "============================================================"
echo "Resultado:"
echo "  OK     : $OK"
echo "  Avisos : $WARN"
echo "  Erros  : $ERRO"
echo "============================================================"
echo

if [ "$ERRO" -eq 0 ]; then

    echo "✓ Ambiente preparado com sucesso!"
    echo
    echo "IMPORTANTE:"
    echo "Feche e abra o terminal novamente antes de usar o ambiente."
    echo
    echo "Para autenticar no Firebase:"
    echo "    firebase login"
    echo
    echo "Para vincular um projeto Flutter ao Firebase:"
    echo "    flutterfire configure"
    echo
    echo "Para publicar um projeto Flutter Web:"
    echo "    flutter build web"
    echo "    firebase deploy --only hosting"

else

    echo "⚠ Existem problemas que precisam ser verificados."
    echo "Veja os itens marcados como [ERRO] acima."

fi

echo
