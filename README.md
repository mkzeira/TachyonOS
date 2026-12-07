# TachyonOS

Sistema com a cara do **Windows 11**, em **português (Brasil)**, que roda programas do Windows (**`.exe`**) através do Wine.

## O que é (e o que NÃO é)

- **Base:** Linux (Ubuntu 24.04 "noble" — herança do Winux). O kernel, o ambiente gráfico e o Wine são programas Linux. Portanto, **não é possível "remover o Linux"** e o sistema continuar funcionando — sem eles, não há sistema.
- **Experiência do usuário:** apenas apps Windows. Os aplicativos Linux ficam **ocultos** do menu; o usuário abre `.exe` com duplo clique.
- **Único jeito de ter SOMENTE `.exe` de verdade:** usar o próprio Windows 11.

## Recursos

- Visual Windows 11 (barra de tarefas, menu iniciar central).
- Idioma Português (Brasil) — sistema e menu.
- Wine 11 pré-instalado: rodar `.exe` / `.msi` com duplo clique.
- Aplicativos Linux ocultos do menu.
- Atualizações via `tachyon-update`.

## Limitações conhecidas

- Jogos com **anti-cheat de kernel** (Valorant/Vanguard, EA, BattlEye, EAC) não rodam — limitação do Linux/Wine, não do TachyonOS.
- Alguns softwares com DRM pesado ou drivers profundos podem não funcionar no Wine.

## Build da ISO

A ISO é remasterizada a partir da base Winux (Ubuntu noble + visual Win11) usando Docker (xorriso + squashfs).

```bash
docker build -t tachyonos-build ./build
docker run --rm -it --privileged -v "<PASTA_TRABALHO>:/work" tachyonos-build \
  bash /work/build/remaster.sh /work/base.iso /work/TachyonOS.iso
```

## Atualizações

```bash
bash updater/tachyon-update.sh
```

## Repositório

https://github.com/mkzeira/TachyonOS
