![Vim Screenshot](https://upload.wikimedia.org/wikipedia/commons/5/55/Vim-%28logiciel%29-console.png)  

> **Criador:** Alexsander/Mx404error 
```mar
## 🔹 Instalação do VimRed

1. Clone o repositório:

```bash
git clone https://github.com/Alexsander/VimRed.git
cd VimRed
````

2. Faça backup dos seus arquivos atuais (opcional, mas recomendado):

```bash
mv ~/.vimrc ~/.vimrc.bak
mv ~/.config/i3 ~/.config/i3.bak
mv ~/.config/kitty ~/.config/kitty.bak
mv ~/.config/picom ~/.config/picom.bak
```

3. Copie os arquivos para seus locais corretos:

```bash
cp .vimrc ~/.vimrc
cp -r .config/i3 ~/.config/
cp -r .config/kitty ~/.config/
cp -r .config/picom ~/.config/
```

> **Observação sobre o Vim:**
> Você pode **copiar o arquivo `.vimrc` deste repositório e substituir seu arquivo atual** ou **mesclar manualmente** suas configurações antigas com este setup futurista neon.
> Isso permite que você mantenha personalizações antigas sem perder nada.

---

## 🔹 Configuração do Vim

1. Instale o gerenciador de plugins **vim-plug** (se ainda não tiver):

```bash
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

2. Abra o Vim e instale os plugins:

```vim
:PlugInstall
```

3. Plugins inclusos:

* `embark-theme/vim` → Tema neon futurista vermelho
* `itchyny/lightline.vim` → Statusline estiloso
* `sheerun/vim-polyglot` → Syntax highlight avançado
* `preservim/nerdtree` → Explorador de arquivos
* `neoclide/coc.nvim` → Autocomplete profissional
* `ryanoasis/vim-devicons` → Ícones futuristas
* `junegunn/fzf` e `junegunn/fzf.vim` → Busca rápida
* `tpope/vim-surround` → Manipulação de parênteses e aspas
* `Yggdroot/indentLine` → Linhas de indentação neon
* `airblade/vim-gitgutter` → Mudanças Git em tempo real
* `nvim-treesitter/nvim-treesitter` → Syntax highlight moderno

---

## 🔹 Manual Offline do Vim

* Abra o arquivo `Manual_VimRed.html` no navegador após baixar o repositório.
* Contém explicações detalhadas sobre:

  * Navegação
  * Atalhos
  * NERDTree
  * FZF
  * CoC (autocomplete)
  * Tree-sitter
  * Git no Vim
  * Personalizações neon cyberpunk

> Todo estilizado com cores neon vermelho e visual futurista.

---

## 🔹 Atalhos principais do Vim

| Função          | Atalho   |
| --------------- | -------- |
| Salvar          | Ctrl + s |
| Fechar          | Ctrl + q |
| Salvar + fechar | Ctrl + x |
| Buscar          | Ctrl + f |
| Próxima aba     | Ctrl + → |
| Aba anterior    | Ctrl + ← |
| Abrir NERDTree  | Ctrl + n |

---


