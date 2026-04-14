# Tutoriais de Gaussian16

Série de tutoriais hands-on de Gaussian16 para o Filipe.

## Tutoriais disponíveis

| # | Tutorial | Molécula | Tópico |
|---|----------|----------|--------|
| 1 | [`tutorial_gaussian16.pdf`](tutorial_gaussian16.pdf) | Naftaleno (C₁₀H₈) | Otimização, frequências, afinidade eletrônica, orbitais |
| 2 | [`tutorial_limiar_dissociacao.pdf`](tutorial_limiar_dissociacao.pdf) | Nitrometano (CH₃NO₂) | Limiar de dissociação via DEA com G4(MP2) |

---

## Tutorial 1 — Gaussian16 básico (naftaleno)

### Conteúdo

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
├── tutorial_gaussian16.tex           # Tutorial 1 (LaTeX)
├── tutorial_gaussian16.pdf           # Tutorial 1 (PDF)
├── tutorial_limiar_dissociacao.tex   # Tutorial 2 (LaTeX)
├── tutorial_limiar_dissociacao.pdf   # Tutorial 2 (PDF)
├── inputs/
│   ├── naftaleno.xyz                 # Coordenadas XYZ do naftaleno
│   ├── naftaleno_opt.com             # Tut.1 — Otimização + freq
│   ├── naftaleno_sp_neutro.com       # Tut.1 — SP neutro
│   ├── naftaleno_sp_anion.com        # Tut.1 — SP ânion
│   ├── ch3no2_g4mp2.com              # Tut.2 — G4(MP2) do nitrometano
│   ├── ch3_radical_g4mp2.com         # Tut.2 — G4(MP2) do radical CH₃•
│   └── no2_anion_g4mp2.com           # Tut.2 — G4(MP2) do ânion NO₂⁻
└── scripts/
    ├── submit_slurm.sh               # Submissão SLURM
    ├── submit_pbs.sh                 # Submissão PBS/Torque
    └── extract_g4mp2.sh              # Extrai E(0 K), H(298), G(298) dos .log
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

## Compilar os tutoriais (LaTeX)

```bash
pdflatex tutorial_gaussian16.tex           && pdflatex tutorial_gaussian16.tex
pdflatex tutorial_limiar_dissociacao.tex   && pdflatex tutorial_limiar_dissociacao.tex
```

---

## Tutorial 2 — Limiar de dissociação (G4(MP2))

### Conteúdo

| Seção | Tópico |
|-------|--------|
| 1 | Visão geral — limiar termodinâmico e sua relação com DEA |
| 2 | Base teórica — reação M + e⁻ → A• + B⁻ e conservação de carga/spin |
| 3 | Pré-cálculo — definindo carga e multiplicidade dos produtos (seção central) |
| 4 | O método G4(MP2) — o que é método composto, 7 etapas internas, limitações |
| 5 | Montando os inputs — exemplos completos para M, A•, B⁻ |
| 6 | Temperatura — keyword `Temperature=` e `ReadIsotopes` |
| 7 | Extraindo energias — grep patterns, significado físico |
| 8 | Calculando o limiar — fórmulas 0 K, 298 K, G, exemplo numérico |
| 9 | Interpretação física — ΔE_th vs appearance energy experimental |
| 10 | Outros canais do nitrometano — exercício |
| 11 | Troubleshooting específico do G4(MP2) |
| Apêndice | Cheat sheet — keywords, fórmulas, checklist |

### Reação-exemplo

```
CH₃NO₂ + e⁻  →  CH₃•  +  NO₂⁻
(0 1)          (0 2)   (-1 1)
```

Conservação: carga −1 ✓, multiplicidade 2 (dupleto) ✓.

### Rodar os três cálculos G4(MP2)

```bash
g16 < inputs/ch3no2_g4mp2.com       > ch3no2_g4mp2.log
g16 < inputs/ch3_radical_g4mp2.com  > ch3_radical_g4mp2.log
g16 < inputs/no2_anion_g4mp2.com    > no2_anion_g4mp2.log
```

### Extrair energias (Hartree)

```bash
./scripts/extract_g4mp2.sh *_g4mp2.log
```

Ou manualmente:
```bash
grep -E "G4MP2\(0 K\)|G4MP2 Enthalpy|G4MP2 Free Energy" *_g4mp2.log
```

### Calcular o limiar

```
ΔE_th(0 K) = E(CH₃•) + E(NO₂⁻) − E(CH₃NO₂)   [Hartree]
ΔE_th(eV)  = ΔE_th(Hartree) × 27.2114
```

Valor esperado para CH₃NO₂ → CH₃ + NO₂⁻: ~0,3–0,5 eV (ordem de grandeza, para sanity check).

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

