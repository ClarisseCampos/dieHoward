# dieHoward — Pipeline TTS Local para Audiobooks

<div align="center">

  ![Logo DieHoward](gui/src-tauri/icons/icon.png)

</div>

---

## 1. Sobre

**dieHoward** é um sistema local de conversão de texto em fala (TTS) voltado para transformar livros e textos longos em audiobooks sem depender de APIs pagas ou serviços em nuvem.

### Origem do Nome

O nome nasceu como referência a um monólogo do filme *Pearl* (2022), interpretado por Mia Goth.

> *"Howard... Eu te odeio tanto por ter me deixado aqui. Às vezes eu espero que você morra. Me desculpa. É horrível admitir isso, mas é a verdade"* — [Trecho do Monólogo](https://youtu.be/kj8UiWw2lxg)

O trecho serviu de base de testes para avaliar ritmo, entonação e pronúncia de nomes estrangeiros (como *Howard*), buscando reduzir a sensação robótica na síntese de voz.

---

## 2. Principais Recursos

- **100% Local e Privado:** Processamento local sem envio de textos ou áudios para servidores externos.
- **Formatos Suportados:** Extração de texto e capítulos para arquivos `.txt`, `.pdf` e `.epub`.
- **Modos de Saída:** Geração em arquivo único (`.wav`) ou divisão por capítulos.
- **Motores de Voz (PT-BR):**
  - **Kokoro-82M:** Múltiplas vozes (`pf_dora`, `pm_alex`, `pm_santa`).
  - **Piper TTS:** Opção mais leve (`pt_BR-faber-medium`), com normalização de texto e regras fonéticas/léxicas.
- **Controle de Velocidade e Configurações:** Presets rápidos (`0.75x` a `1.30x`), ajuste fino (`0.50x` a `2.00x`) e persistência de preferências e diretórios.
- **Interface Gráfica e Lançadores:** Interface desktop em Tauri (`gui/`) integrada ao backend Python (`app/gui_bridge.py`), além de `install.sh` e `diehoward.sh` para o Linux.

---

## 3. Instalação e Execução (Linux)

### Pré-requisitos de sistema
* **Python 3.10+** e **`libsndfile`** (além das dependências do Tauri/WebKit caso vá compilar a interface gráfica):
  * **Ubuntu / Linux Mint:** `sudo apt install -y python3 python3-venv libsndfile1`
  * **Rocky Linux / Fedora / RHEL:** `sudo dnf install -y python3.11 libsndfile`

### Instalação

Via `git clone`:

```bash
git clone https://github.com/ClarisseCampos/dieHoward.git
cd dieHoward
chmod +x install.sh diehoward.sh
./install.sh
```

Ou baixando o arquivo compactado:

```bash
curl -fL https://github.com/ClarisseCampos/dieHoward/archive/refs/heads/main.tar.gz -o dieHoward.tar.gz
tar -xzf dieHoward.tar.gz
cd dieHoward-main
chmod +x install.sh diehoward.sh
./install.sh
```

### Execução
- Abra o aplicativo pelo menu do sistema (via atalho `.desktop` gerado na instalação) ou execute `./diehoward.sh` na raiz do projeto.
- Coloque seus arquivos `.txt`, `.pdf` ou `.epub` na pasta de entrada (`data/input/` por padrão) e confira os áudios gerados na pasta de saída (`data/output/` por padrão).

---

## 4. Premissa de Ambiente

O projeto é desenvolvido e testado em ambiente modesto (Linux Mint em processador Ryzen 5 3400G com vídeo integrado Vega), priorizando viabilidade em hardware comum, com suporte a CPU e aproveitamento de aceleração GPU quando disponível no ambiente.

---

## 5. Estrutura do Projeto

```text
dieHoward/
├── diehoward.sh               # Lançador principal no Linux
├── install.sh                 # Script de instalação e criação de atalho
├── README.md                  # Documentação do projeto
├── .gitignore                 # Arquivos e pastas ignorados pelo Git
├── app/                       # Pontos de entrada e ponte Python
│   ├── app.py                 # Interface de terminal (TUI)
│   ├── gui_bridge.py          # Ponte JSON para a interface gráfica
│   └── requirements.txt       # Dependências Python
├── common/                    # Núcleo compartilhado
│   ├── pipeline.py            # Orquestração de extração, normalização e síntese
│   ├── settings.py            # Gerenciamento de configurações
│   ├── parser.py              # Leitura de TXT, PDF e EPUB
│   ├── normalizer.py          # Normalização de texto e pronúncia
│   ├── model_downloader.py    # Download de modelos
│   └── config/                # Regras fonéticas e léxico (ipa_rules.json, lexicon.json)
├── engines/                   # Motores TTS
│   ├── kokoro/                # Integração Kokoro-82M
│   └── piper/                 # Integração Piper TTS
├── gui/                       # Interface gráfica (Tauri / frontend)
├── models/                    # Modelos locais (ignorados pelo Git)
└── data/                      # Pastas input/, output/ e temp/ (ignoradas pelo Git)
```

---

## 6. Engenharia Fonética e Normalização

Para melhorar a naturalidade da leitura em português e lidar com palavras estrangeiras, abreviações ou pontuação em textos longos, o projeto combina normalização textual, regras fonéticas/léxicas e ajustes de pronúncia antes da síntese de áudio.

---

## 7. Roadmap

- [x] Extração de texto e separação de capítulos (`.txt`, `.pdf`, `.epub`)
- [x] Suporte aos motores Kokoro-82M e Piper TTS com controle de velocidade
- [x] Configurações persistentes e scripts de instalação/execução no Linux
- [ ] Refinamento contínuo da interface gráfica e empacotamento multiplataforma
- [ ] Melhorias na detecção de diálogos, pronúncias estrangeiras e retomada de síntese