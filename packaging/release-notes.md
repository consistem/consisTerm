<!--
  The body every release draft opens with. The notes are in Brazilian
  Portuguese, the language the people using consisTerm read. Novidades is the
  release being cut: the commit that bumps the version rewrites it, so the
  draft opens with it already written. {version} is replaced with the version
  number, and GitHub's generated list of changes follows this text under the
  headings in .github/release.yml.
-->
## Novidades

- **Ícone da barra de tarefas:** nas Configurações dá para escolher o ícone do
  consisTerm entre os que vêm com o programa (Original, Branco, Neon, Água,
  Natal, Metal) ou um arquivo seu (PNG, ICO, GIF ou BMP). Ele aparece na barra de
  tarefas, na troca de janelas e na página Sobre, e o atalho fixado na barra de
  tarefas acompanha a escolha.
- **Proteção de tela com imagem:** um novo tipo de proteção de tela preenche a
  janela com uma imagem PNG ou GIF animado à sua escolha.
- **Diagnóstico removido:** a página de verificações do ambiente, lançada na
  0.2.1, saiu do programa.

## Instalação

| arquivo | o que é |
| --- | --- |
| `consisterm-{version}-windows-x64.exe` | o executável para Windows; basta abrir. |
| `consisterm-{version}-windows-x64.zip` | o mesmo executável com o README. |
| `consisterm-{version}-windows-x64-setup.zip` | extraia o ZIP e abra o instalador para instalar no seu usuário, com atalho no menu Iniciar. |
| `consisterm-{version}-linux-x86_64.AppImage` | Linux em um arquivo só: `chmod +x` e execute. |
| `consisterm-{version}-linux-x86_64.tar.gz` | o mesmo programa para Linux, como árvore de pastas. |
| `consisterm-{version}-linux-x86_64.deb` | instalador para Ubuntu e Debian. |
| `consisterm-{version}-linux-x86_64.rpm` | instalador para Fedora e RHEL. |
| `consisterm-{version}-macos-universal.dmg` | `consisTerm.app` para Apple silicon e Intel, macOS 11 ou mais novo. |
| `consisterm-{version}-macos-universal.pkg` | instalador para macOS. |
| `SHA256SUMS.txt` | os checksums de todos os arquivos acima. |

Quem já tem o consisTerm instalado recebe a atualização pelo próprio programa.
