# Tutorial de Gaussian16 

Tutorial hands-on de Gaussian16 usando **naftaleno (C₁₀H₈)** como molécula-exemplo. 

## Conteúdo

| Seção | Tópico |
|-------|--------|
| 1 | O tutorial — o que é o Gaussian16 e fluxo de trabalho |
| 2 | Breve base teórica — métodos (HF, DFT, MP2, CCSD(T)) e bases |
| 3 | Estrutura de um input — anatomia de um `.com` |
| 4 | A molécula — naftaleno, coordenadas e input completo |
| 5 | Otimização de geometria — `opt freq`, convergência, frequências imaginárias |
| 6 | Cálculos single point — SP neutro e ânion |
| 7 | Afinidade eletrônica — VEA, AEA, como calcular |
| 8 | Visualização de orbitais — Chemcraft (HOMO, LUMO, densidade de spin) |
| 9 | Rodando no cluster — scripts SLURM e PBS |
| 10 | Dicas e troubleshooting — SCF, ânions, frequências imaginárias |
| Apêndice | Cheat sheet — keywords, métodos, bases, unidades |

## Estrutura do repositório

```
.
├── README.md
├── tutorial_gaussian16.tex      # Tutorial completo (LaTeX)
├── tutorial_gaussian16.pdf      # Tutorial compilado (PDF)
├── inputs/
│   ├── naftaleno.xyz            # Coordenadas XYZ do naftaleno
│   ├── naftaleno_opt.com        # Otimização de geometria + frequências
│   ├── naftaleno_sp_neutro.com  # Single point — neutro (0 1)
│   └── naftaleno_sp_anion.com   # Single point — ânion (-1 2)
└── scripts/
    ├── submit_slurm.sh          # Script de submissão SLURM
    └── submit_pbs.sh            # Script de submissão PBS/Torque
```

## Inputs prontos para uso

Todos os inputs estão na pasta `inputs/` e podem ser usados diretamente. A molécula-exemplo é o **naftaleno (C₁₀H₈)** com coordenadas do PubChem (CID 931).

### 1. Otimização de geometria + frequências

```
#p B3LYP/6-31G(d) opt freq
```

- **Arquivo:** [`inputs/naftaleno_opt.com`](inputs/naftaleno_opt.com)
- **Método:** B3LYP/6-31G(d)
- **Carga/Mult:** 0 1 (neutro, singleto)
- **O que faz:** Encontra a geometria de equilíbrio e calcula frequências vibracionais

### 2. Single point — neutro

```
#p wB97XD/aug-cc-pVDZ sp pop=full
```

- **Arquivo:** [`inputs/naftaleno_sp_neutro.com`](inputs/naftaleno_sp_neutro.com)
- **Método:** ωB97X-D/aug-cc-pVDZ
- **Carga/Mult:** 0 1 (neutro, singleto)
- **O que faz:** Calcula energia no nível de teoria mais alto na geometria otimizada

### 3. Single point — ânion

```
#p wB97XD/aug-cc-pVDZ sp pop=full
```

- **Arquivo:** [`inputs/naftaleno_sp_anion.com`](inputs/naftaleno_sp_anion.com)
- **Método:** ωB97X-D/aug-cc-pVDZ (com funções difusas — obrigatório para ânions!)
- **Carga/Mult:** -1 2 (ânion, dupleto)
- **O que faz:** Calcula energia do ânion para obter a afinidade eletrônica

## Como usar

### Rodar localmente

```bash
g16 < inputs/naftaleno_opt.com > naftaleno_opt.log
```

### Submeter no cluster (SLURM)

```bash
# Edite o script com os dados do seu cluster
vim scripts/submit_slurm.sh

# Submeta
sbatch scripts/submit_slurm.sh
```

### Calcular a afinidade eletrônica

Após rodar os single points do neutro e do ânion:

```bash
# Extrair energias
grep "SCF Done" naftaleno_sp_neutro.log | tail -1
grep "SCF Done" naftaleno_sp_anion.log | tail -1

# VEA = E(neutro) - E(ânion)
# Converter: resultado_em_Hartree × 27.2114 = resultado_em_eV
```

### Visualizar orbitais

```bash
# Converter checkpoint
formchk naftaleno_sp_neutro.chk naftaleno_sp_neutro.fchk

# Abrir no Chemcraft: File → Open → naftaleno_sp_neutro.fchk
# Tools → Orbitals → Render molecular orbitals
# HOMO = orbital #34, LUMO = orbital #35
```

## Compilar o tutorial (LaTeX)

```bash
pdflatex tutorial_gaussian16.tex
pdflatex tutorial_gaussian16.tex  # segunda passada para o sumário
```

## Referências rápidas

| Método | No Gaussian | Uso típico |
|--------|-------------|------------|
| B3LYP | `B3LYP` | Geometrias, frequências |
| ωB97X-D | `wB97XD` | Energias, ânions |
| CAM-B3LYP | `CAM-B3LYP` | Excitações eletrônicas |
| M06-2X | `M062X` | Termoquímica |
| MP2 | `MP2` | Referência |
| CCSD(T) | `CCSD(T)` | Benchmark |

| Espécie | Carga | Multiplicidade | Input |
|---------|-------|----------------|-------|
| Neutro (par de e⁻) | 0 | 1 | `0 1` |
| Ânion (radical) | -1 | 2 | `-1 2` |
| Cátion (radical) | +1 | 2 | `+1 2` |

| De | Para | Fator |
|----|------|-------|
| Hartree | eV | × 27.2114 |
| Hartree | kcal/mol | × 627.509 |
| eV | cm⁻¹ | × 8065.54 |

