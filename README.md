# GOFLOX OS — x86_64 independente (v0.2)

Projeto experimental de sistema operacional independente. Kernel C++ freestanding,
boot protocol Limine, scripts Bash e protótipo de desktop HTML5/CSS/JavaScript.

**Estado:** código-fonte inicial para desenvolvimento; ainda não é um sistema pronto
para uso diário. O desktop web é um protótipo separado, não executado pelo kernel.
Drivers, GDT/IDT, memória virtual, processos, sistema de arquivos, rede e runtime web
ainda precisam ser implementados.

## Requisitos
Linux/WSL2, make, xorriso, qemu-system-x86, compilador cruzado x86_64-elf e
uma cópia local do Limine. Defina `LIMINE_DIR=/caminho/para/limine`.

## Compilar e testar
```bash
make
make run
```
Prévia visual: abra `interface/index.html` em um navegador.

O Makefile requer os arquivos de boot do Limine no diretório indicado por
`LIMINE_DIR`. O cabeçalho `boot/limine.h` marca explicitamente os IDs como
provisórios: substitua-os pelo cabeçalho oficial da mesma versão do Limine antes
de tentar gerar uma ISO funcional.
