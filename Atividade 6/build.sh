
#!/usr/bin/env bash

# Interrompe o script caso algum comando falhe
set -o errexit

# Instala as dependências de produção
mix deps.get --only prod

# Compila a aplicação
MIX_ENV=prod mix compile

# Compila os assets
MIX_ENV=prod mix assets.build

# Otimiza e prepara CSS e JavaScript
MIX_ENV=prod mix assets.deploy

# Gera os scripts de inicialização da aplicação
MIX_ENV=prod mix phx.gen.release

# Monta a release de produção
MIX_ENV=prod mix release --overwrite
