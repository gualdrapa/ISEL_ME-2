### A Pluto.jl notebook ###
# v1.1.2

#> [frontmatter]
#> tags = ["lab-report", "module4"]
#> title = "📄 TL4: Máquina Síncrona sobre Rede Eléctrica"
#> layout = "layout.jlhtml"

using Markdown
using InteractiveUtils

# ╔═╡ 9025b7d8-e7cf-58fe-bc55-da78ccf6f915
using PlutoUI, PlutoTeachingTools, PlutoPlotly
#=
Short packages description:
 - PlutoUI.jl, to add interactivity objects to notebook
 - PlutoTeachingTools.jl, to enhance the notebook
 - PlutoPlotly.jl, interactive graphics written in Julia (Plotly)
=#

# ╔═╡ 97a94766-016b-52df-95ee-85a7b7466da5
using Base64: base64encode

# ╔═╡ ce436b55-24ec-5e9a-923b-5b4eb74d0b24
HTML("""
<div style='text-align:left; font-family:monospace; line-height:1.8'>
<b>Link para o Notebook:</b> <a href="https://git.tiago.pt/ISEL_ME-2/TL4/TL4_MEII_2627_51N1_G3.jl">TL4_MEII_2627_51N1_G3.jl</a><br>
<b>Relatórios de ME-II:</b> <a href="https://git.tiago.pt/ISEL_ME-2/">git.tiago.pt/ISEL_ME-2</a>
</div>
""")

# ╔═╡ 27a65bc9-e103-54b9-90aa-b8b0c492a64c
md"""
---

$(html"<p><center style='font-size:19px;font-family:monospace'><b>MÁQUINAS ELÉCTRICAS SÍNCRONAS TRIFÁSICAS</b></center></p>")

$(html"<p><center style='font-size:19px;font-family:monospace'>RELATÓRIO</center></p>")

$$\colorbox{Bittersweet}{\textcolor{white}{\textbf{TL4: Máquina Síncrona sobre Rede Eléctrica}}}$$

---
"""

# ╔═╡ 6c25d464-dfa1-54d2-84ad-acec0fe2ca36
md"""
$(html"<p><center style='line-height:1.7'><b>Instituto Superior de Engenharia de Lisboa</b><br>Instituto Politécnico de Lisboa<br>Departamento de Engenharia Electrotécnica, Energia e Automação Industrial (DEEEA)</center></p>")
"""

# ╔═╡ eed4d837-9e0d-5637-858e-d38519cc7b61
HTML("""
<div style='display:grid; grid-template-columns:1fr 1fr; gap:2rem; line-height:1.65; text-align:center'>
<div>
<div style='display:inline-block; text-align:left'>
<b>Alunos</b><br>
Bruno Ferros · A51622<br>
Diogo Rocha · A47622<br>
Rafael Carvalho · A48870<br>
Tiago Soares · A47610
</div>
</div>
<div>
<div style='display:inline-block; text-align:left'>
Professor Ricardo Luís<br>
<b>Ano lectivo:</b> 2026/2027<br>
<b>Turma:</b> 51N1<br>
<b>Grupo:</b> 3<br>
<b>Data:</b> 3 de Dezembro de 2026
</div>
</div>
</div>
""")

# ╔═╡ 0eb13b30-79c4-5cd4-9b6e-e808a5d29b51
md"""
# 1 - Introdução

O Trabalho Laboratorial 4 (TL4) estuda a máquina síncrona trifásica (MST) ligada a uma rede eléctrica, primeiro à rede do laboratório e depois a uma rede isolada formada por três alternadores em paralelo.
"""

# ╔═╡ 1e360611-b6f6-516e-a2cf-a86d9b3f4a91
md"""
## 1.1 - Enquadramento

Nos ensaios TL4.1 e TL4.2 a rede do laboratório é considerada de potência infinita: a tensão e a frequência não dependem do que a MST faz. A velocidade fica presa à frequência da rede pelo acoplamento magnético entre o rotor e o campo girante, e restam ao operador duas variáveis:

- a potência mecânica no veio, que fixa a potência activa, ``P``;
- a corrente de excitação, ``I_{exc}``, que fixa a potência reactiva, ``Q``.

No ensaio TL4.3 deixa de haver potência infinita. Três alternadores alimentam uma carga RL e a tensão e a frequência passam a depender deles. O enunciado[^RLuis_enunciados] coloca duas perguntas para este caso: como manter ``U`` e ``f`` quando a carga varia, e como alterar a repartição da carga entre alternadores sem mexer em ``U`` e ``f``.

Em todo o relatório usa-se a convenção de gerador: ``P>0`` quando a máquina fornece potência activa à rede (alternador) e ``Q>0`` quando fornece potência reactiva (sobreexcitada).
"""

# ╔═╡ 829ae9c3-758e-53b1-8651-a27b4b0c9bfd
md"""
## 1.2 - Objectivos

Os objectivos definidos no enunciado são:

1. Compreender as funções da MST na rede eléctrica;
1. Elaborar e implementar esquemas de ligação da MST para operação na rede eléctrica;
1. Executar os procedimentos de ligação da MST à rede e operá-la nos quatro quadrantes (alternador, motor e compensador síncrono);
1. Obter experimentalmente e interpretar as curvas V (curvas de Mordey);
1. Associar alternadores síncronos em paralelo numa rede isolada, garantindo a repartição de carga com tensão e frequência constantes;
1. Desenvolver e interpretar diagramas vectoriais de tensões da MST em diferentes condições de operação.

O trabalho foi dividido em três ensaios:

- **TL4.1**: ligação à rede eléctrica e funcionamento nos quatro quadrantes;
- **TL4.2**: curvas de Mordey;
- **TL4.3**: paralelo de três alternadores em rede isolada.
"""

# ╔═╡ a60d0f17-cf14-5e1d-b696-479c0302fd32


# ╔═╡ d4188e08-51b6-5534-a50e-b3aa33277e62
md"""
# 2 - Procedimentos de ensaios

Nesta secção apresentam-se os esquemas de ligações, o material utilizado e a condução de cada ensaio.
"""

# ╔═╡ b1f6a699-3391-5c82-a555-3792c9e88d6f
aside((md"""
!!! info "Bancada"
	Foi utilizada a **bancada n.º 3**, a mesma do TL5. No TL4.3 participaram também as bancadas n.º 4 e n.º 5.
"""), v_offset=80)

# ╔═╡ e48f383c-434a-5ebb-89cf-7cffca4d5314
md"""
| Equipamento | Características principais |
|:--|:--|
| Alternador síncrono trifásico Leroy-Somer, pólos salientes, sem barras amortecedoras | 9 kVA; 7 kW; cos φ 0,8; 400 V; 12 A; 1500 rpm; excitação 42,8 V / 2,38 A |
| Motor CC Elektromotoren Werke Kaiser | 5,5 kW; 220 V; 29 A; 1500–2000 rpm; excitação 0,59…0,35 A |
| Motor CA Elektra com variador de velocidade | accionamento no TL4.3 |
| Painel de sincronização | duplo voltímetro, duplo frequencímetro, sincronoscópio e lâmpadas |
| Caixas de cargas resistivas e indutivas | escalões de 2900 W e 2900 VAr |
| Aparelhos de medida | multímetro digital, pinça amperimétrica, medidores de ``P`` e ``Q`` da bancada |
| Interruptor fusível e cabos de ligação | - |
"""

# ╔═╡ 29c30120-ace5-5988-b0d4-e8cd1f15c27c


# ╔═╡ 9d2f250b-287b-5c56-854c-faa911bd2db9


# ╔═╡ 09cb3d3b-d748-5a48-8b5c-976522804671
md"""
# 3 - Resultados experimentais

Apresentam-se os valores registados em cada ensaio, sem interpretação nesta fase. Os gráficos do relatório são interactivos: ao passar o rato (ou tocar) num ponto aparecem os seus valores, e na legenda pode ligar-se e desligar-se cada série. Os textos referem-se aos valores iniciais dos cursores.
"""

# ╔═╡ d9a3cf9c-f713-59e5-92c1-0661d07766c6
md"""
## 3.1 - TL4.1: funcionamento nos quatro quadrantes
"""

# ╔═╡ 049fdeb7-0903-577e-8065-738ad9898380
begin
	U_N  = 400.0           # V, tensão composta da rede
	U_f  = U_N / √3        # V, tensão por fase
	# Pontos 0 a 8 do ensaio dos quatro quadrantes (convenção de gerador)
	Iexc_q = [0.79, 0.958, 0.668, 0.769, 0.823, 0.968, 0.924, 0.643, 0.698]   # A
	I_q    = [0.5, 2.0, 1.75, 1.75, 2.0, 2.0, 2.25, 2.25, 2.75]               # A
	P_q    = [0.0, 0.0, 0.0, -1.0, 1.0, 1.0, -1.0, -1.0, 1.0]                 # kW
	Q_q    = [0.0, 1.0, -1.0, 0.0, 0.0, 1.0, 1.0, -1.0, -1.0]                 # kvar
	modo_q = ["a flutuar na rede", "compensador sobreexcitado", "compensador subexcitado",
		"motor, cos φ = 1", "alternador, cos φ = 1", "alternador sobreexcitado (I)",
		"motor sobreexcitado (IV)", "motor subexcitado (III)", "alternador subexcitado (II)"]
end;

# ╔═╡ 46aa59a8-d600-5025-9667-3790696e7e53
md"""
!!! warning "📌 Confirmar antes de entregar"
	Os valores desta tabela vêm do ficheiro `TL4.xlsx`. Confirmar que foram medidos pelo grupo este ano e, se não foram, indicar a origem. Apagar esta nota depois.
"""

# ╔═╡ 59f37855-0c57-5d7e-a175-1b7a05f8ce37
md"""
## 3.2 - TL4.2: curvas de Mordey

As correntes de excitação estão em mA, tal como foram registadas. Os ramos designam-se por subexcitado (``I_{exc}`` abaixo do mínimo da curva) e sobreexcitado (acima do mínimo).
"""

# ╔═╡ 17259ab7-5a81-5a14-a374-60974de859a1
begin
	# P = 0 kW (só foi registado o ramo sobreexcitado)
	I_m0  = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 11.5]                                   # A
	ix_m0 = [911, 1012, 1086, 1185, 1277, 1384, 1500, 1600, 1710, 1839, 1982, 2040]     # mA
	# P = 1,5 kW
	I_m1s  = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11];  ix_m1s = [842, 746, 633, 536, 452, 368, 277, 216, 115, 9]
	I_m1e  = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11];  ix_m1e = [842, 1059, 1186, 1294, 1397, 1497, 1612, 1736, 1858, 1980]
	# P = 3 kW
	I_m3s  = [4, 5, 6, 7, 8, 9, 10, 11];        ix_m3s = [370, 286, 234, 195, 159, 142, 113, 102]
	I_m3e  = [4, 5, 6, 7, 8, 9, 10, 11];        ix_m3e = [397, 466, 519, 571, 612, 655, 700, 746]
	# P = 4,5 kW
	I_m4s  = [6, 7, 8, 9, 10, 11, 12];          ix_m4s = [416, 311, 264, 226, 192, 184, 151]
	I_m4e  = [6, 7, 8, 9, 10, 11];              ix_m4e = [410, 530, 589, 644, 690, 732]
	# «Ponto mínimo (kvar = 0)» anotado no fim da folha
	ix_min_1 = 336   # mA, P = 1,5 kW
	ix_min_3 = 363   # mA, P = 3 kW
end;

# ╔═╡ 3f681c15-504a-5467-b814-e065844bea5f
begin
	etapa = ["1. Carga de 2900 VAr", "2. Ajuste da tensão e de Q", "3. Carga de 5800 W, sem reactiva", "4. Correcção de Q para 0",
		"5. Repartição de P", "6. Mais 2900 VAr; P na B3", "7. B4 e B5 sem turbina", "8. Toda a carga retirada", "9. Q corrigida para 0"]
	# Bancada 3 (convenção de gerador; o sinal de Q na etapa 8 resulta do balanço, ver 4.4)
	P_b3 = [-0.25, 0.1, 1.25, 1.5, 2.9, 6.5, 6.5, 1.0, 0.75]      # kW
	Q_b3 = [0.0, 1.0, 0.9, 0.0, 0.0, 0.0, 0.0, -2.5, 0.0]         # kvar
	I_b3 = [0.0, 1.25, 2.0, 1.75, 4.0, 8.75, 8.5, 3.5, 1.0]       # A
	# Bancada 5
	P_b5 = [0.3, 0.075, 0.8, 0.8, 1.5, 0.0, -0.4, -0.3, -0.3]     # kW
	Q_b5 = [0.4, 1.0, 0.7, 0.0, 0.1, 1.6, 1.6, 0.4, 0.0]          # kvar
	# Carga ligada (valores nominais dos escalões)
	P_c  = [0.0, 0.0, 5.8, 5.8, 5.8, 5.8, 5.8, 0.0, 0.0]          # kW
	Q_c  = [2.9, 2.9, 0.0, 0.0, 0.0, 2.9, 2.9, 0.0, 0.0]          # kvar
	nota_b = ["-", "reactiva reduzida até 1000 VAr", "Q capacitiva", "Q levada a 0", "P ajustada para 1500 W",
		"P retirada; Q dividida com a B5", "turbina desligada", "aumento considerável da tensão", "Q levada a 0"]
end;

# ╔═╡ c29377c2-576d-54ac-8c3f-fcf81357cd29
md"""
Observações registadas durante o ensaio:

- ao ligar a primeira carga, a tensão e a frequência desceram;
- na etapa 5 a frequência subiu e teve de ser baixada de novo;
- na etapa 6 a velocidade da bancada 3 foi levada até ao máximo do variador e a excitação foi reduzida para baixar a tensão;
- ao retirar a carga (etapa 8) a tensão aumentou muito, e foi preciso baixar a velocidade e a excitação;
- a leitura de 8,75 A da etapa 6 está pouco legível no manuscrito e podia ser 5,75 A. Adoptou-se 8,75 A, porque 6,5 kW a 400 V com ``Q=0`` correspondem a 9,4 A;
- a carga resistiva aparece como 5800 W nas notas da bancada 4 e como 5900 W nas da bancada 5. Usou-se 5800 W (2 × 2900 W).
"""

# ╔═╡ 9946a265-91d7-5008-a0a8-dc2249a1820d


# ╔═╡ e9ebac7b-e64f-5245-b0b8-1d5f22962413
md"""
# 4 - Análise de resultados
"""

# ╔═╡ 46e89530-cceb-5884-b155-2fc82bc837ff
md"""
## 4.1 - Condições de sincronização

O interruptor só pode fechar quando a tensão aos seus terminais é praticamente nula nas três fases. Para isso são precisas a mesma sequência de fases, igual valor eficaz, igual frequência e desfasamento nulo. O painel mostra as quatro condições: o duplo voltímetro compara as tensões, o duplo frequencímetro as frequências, e as lâmpadas e o sincronoscópio o desfasamento.
"""

# ╔═╡ ec18cb40-7995-533b-b407-32c81e3ed672


# ╔═╡ eea0200a-225f-5f61-a826-cbcf162496d7
md"""
## 4.2 - Funcionamento nos quatro quadrantes

### 4.2.1 - Diagrama P–Q
"""

# ╔═╡ f6fc0a40-d362-52a1-ba69-885c2a23a453
md"""
### 4.2.3 - Diagramas vectoriais

Os diagramas seguintes estão à escala de tensões, com ``\overline{U}`` na origem das fases. A corrente foi multiplicada por 30 para ser visível. Os cursores alteram ``|P|`` e ``|Q|``; os valores iniciais, 1 kW e 1 kvar, são os do ensaio. A convenção é sempre a de gerador: no funcionamento como motor, a corrente surge no semiplano esquerdo. Com a convenção de motor, ``\overline{E}_0=\overline{U}-jX_s\overline{I}_{motor}``, o diagrama de tensões é o mesmo.
"""

# ╔═╡ b0f4f4cf-50ff-5332-b744-16a1daa585bc


# ╔═╡ f17d9f83-94f3-5ad3-84f4-c23022490106
html"<span id='sec43'></span>"

# ╔═╡ 9f832c84-e7d8-5928-94ed-0c693ee0c765
md"""
## 4.3 - Curvas de Mordey
"""

# ╔═╡ e008e960-d00e-5688-8e85-716d93d4d0a5
html"<span id='sec431'></span>"

# ╔═╡ d463a45e-9286-51df-bcce-33ac86d63a46
md"""
### 4.3.1 - Estimativa da reactância síncrona

O último ponto do ramo subexcitado a 1,5 kW tem 11 A com apenas 9 mA de excitação. Com ``E_0\approx 0`` a máquina absorve da rede a reactiva necessária à sua magnetização, ``Q\approx -3U_f^2/X_s``, o que permite estimar ``X_s`` sem outros ensaios (a máquina é a mesma do TL5):

```math
Q = -\sqrt{(\sqrt{3}\,U\,I)^2 - P^2} \qquad\qquad X_s \approx \frac{U^2}{|Q|}
```
"""

# ╔═╡ 849ed166-1ed3-5a81-9253-248c75a06da9
begin
	S_x  = √3 * U_N * I_m1s[end]              # VA
	Q_x  = √(S_x^2 - 1500^2)                  # VAr absorvidos com Iexc ≈ 0
	Xs   = U_N^2 / Q_x                        # Ω
	Xq_max = 1 / (1500 / (U_N^2 / 2) + 1 / Xs)   # Ω, limite para sustentar 1,5 kW só com binário de relutância
end;

# ╔═╡ 3ad6279e-3a5b-5e7d-a2d5-d2aaf92d1518
html"<span id='sec432'></span>"

# ╔═╡ d268b767-84f1-597a-8ca0-23dbfc9ec029
md"""
### 4.3.2 - Anomalia da excitação a 3 e 4,5 kW

Para cada ponto das curvas conhecem-se ``P`` e ``I``, logo também ``Q`` e ``E_0``. Como ``E_0`` depende só da excitação, todos os pontos, de todas as potências, deviam cair sobre uma única curva ``E_0=f(I_{exc})``. Esta é a forma mais directa de testar os valores registados. A curva de referência é um polinómio de 3.º grau ajustado aos pontos de 0 e 1,5 kW.
"""

# ╔═╡ a57c6b7f-82d6-5cf8-9357-7f8f42c1f11b
k_exc = 2.5;   # factor sugerido pelos dados para as séries de 3 e 4,5 kW (usado só no texto e na tabela dos vértices)

# ╔═╡ 76443dfa-45ca-5bb8-bb34-d4fc7c26118c
md"""
### 4.3.4 - Componentes activa, reactiva e aparente
"""

# ╔═╡ 7d65585c-0aaf-5baa-9abb-42d8d102c849
md"""
### 4.3.5 - Diagramas vectoriais sobre a curva de 1,5 kW

Escolheram-se três pontos da curva de 1,5 kW: 4 A subexcitado (633 mA), o vértice (842 mA) e 4 A sobreexcitado (1186 mA).
"""

# ╔═╡ 7f0c1f72-e8ac-5076-9de6-14fb048cae34


# ╔═╡ b5764984-fafa-5bac-bbe1-db184bfe3bf2
html"<span id='sec441'></span>"

# ╔═╡ d98acb90-41c0-57f5-afca-ae2b8dd28731
md"""
## 4.4 - Paralelo de alternadores em rede isolada

### 4.4.1 - Balanço de potências

Numa rede isolada, a soma das potências das três máquinas tem de ser igual à da carga. Conhecidas as bancadas 3 e 5 e a carga ligada, as potências da bancada 4 obtêm-se por diferença e podem ser comparadas com as notas que essa bancada escreveu:

```math
P_{B4} = P_{carga} - P_{B3} - P_{B5} \qquad\qquad Q_{B4} = Q_{carga} - Q_{B3} - Q_{B5}
```
"""

# ╔═╡ 6cd71888-12e4-54b7-8652-574a2d1d1cb1
begin
	s_f = 2 / 7        # Hz/kW (exemplo)
	s_u = 40 / 5.4     # V/kvar (exemplo)
end;

# ╔═╡ 8270b37f-f369-5a38-847e-52b2b7224aaa
md"""
Foi o que se observou. Na etapa 1 a carga indutiva fez descer a tensão, corrigida com o aumento da excitação. A frequência também desceu, embora a carga fosse reactiva. Os registos não permitem identificar a causa; as perdas adicionais nos enrolamentos e na excitação são uma possibilidade. Na etapa 3 a carga de 5,8 kW fez cair a frequência, corrigida aumentando a velocidade no variador.

Ao retirar a carga (etapa 8) aconteceu o inverso. A excitação estava regulada para fornecer 2,9 kvar e, sem essa carga, a tensão subiu bruscamente. Foi preciso reduzir a excitação e a velocidade.
"""

# ╔═╡ ba2b334a-ffbc-57ae-be20-d84bc53078fc
md"""
Da etapa 4 para a 5, a bancada 3 aumentou a velocidade e passou de 1,5 para 2,9 kW, enquanto as outras duas, em conjunto, desceram de 4,3 para 2,9 kW. A nota «aumentou-se a frequência e depois baixou-se» mostra o que acontece quando uma máquina avança antes de as outras recuarem. Da etapa 1 para a 2 fez-se o mesmo com a excitação, e os 2,9 kvar ficaram divididos em partes quase iguais.

A etapa 3 mostra uma repartição de reactiva mal ajustada. A carga era puramente resistiva, mas as bancadas 3 e 5 forneciam 0,9 e 0,7 kvar, absorvidos pela bancada 4. Era uma corrente de circulação entre alternadores, que ocupa os enrolamentos sem servir a carga. Desapareceu quando a bancada 4 aumentou a excitação e a bancada 3 a reduziu.
"""

# ╔═╡ df41d1eb-8b96-5b57-be18-211fe5bb0ec4


# ╔═╡ b1766e52-32d0-55e9-827e-efa1794683cb
md"""
# Declaração de uso de GenAI

📌 *Ajustar ao uso efectivo.* Recorreu-se a GenAI (Claude, da Anthropic) para estruturar o *notebook*, escrever o código de tratamento dos dados e redigir uma primeira versão do texto e da análise. Os dados experimentais são do grupo e das bancadas participantes. Os autores reviram o conteúdo e assumem a responsabilidade por ele.
"""

# ╔═╡ d58a10fe-f306-58fb-94d0-b84ce97b1fc8
md"""
# Referências

[^RLuis_notebooks]: R. Luís, *Notebooks Computacionais Aplicados a Máquinas Eléctricas II*. Disponível em: <https://ricardo-luis.github.io/me-2/>.

[^RLuis_enunciados]: R. Luís, *Enunciados dos Trabalhos Laboratoriais — Máquinas Eléctricas II*, ISEL, 2026.

[^RLuis_vcurves]: R. Luís, *notebook* [Vcurves.jl](https://ricardo-luis.github.io/me-2/Vcurves.html), colecção *Notebooks Computacionais Aplicados a Máquinas Eléctricas II*.

[^RLuis_paralelo]: R. Luís, *notebook* [ParallelSynAlt.jl](https://ricardo-luis.github.io/me-2/ParallelSynAlt.html), colecção *Notebooks Computacionais Aplicados a Máquinas Eléctricas II*.

[^Fitzgerald]: A. E. Fitzgerald, C. Kingsley e S. D. Umans, *Electric Machinery*, 6.ª ed. New York, NY, USA: McGraw-Hill, 2003.
"""

# ╔═╡ ead1815e-b00a-5946-93fd-8ddca128c31b
begin
	lang_code = "pt-PT"
	html"""<div lang="pt-PT">
	<style>
	@media screen {
		main {
			margin: auto;
			max-width: 1920px;
			padding-left: 5%;
			padding-right: 25.9%;
			}
		}
	pluto-output {
		font-family: system-ui;
		font-size:  100%;
		text-align: justify
	}
	pluto-output p {
		hyphens: auto;
		-webkit-hyphens: auto;
	}
	pluto-output > div > img {
		display: block;
		margin-left: auto;
		margin-right: auto;
	}
	</style>
	</div>
	"""
end

# ╔═╡ 09e33c89-b995-51e4-a54a-e027ce4865e8
begin
	# Logótipo do ISEL (versões para modo claro e escuro, embebidas no notebook, a partir das imagens do repositório dos notebooks da UC)
	my_logos = Dict(
		"isel" => (
			light="data:image/png;base64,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",
			dark="data:image/png;base64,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",
			height=70
		)
	)

	my_links = Dict("isel" => "https://www.isel.pt")
end;

# ╔═╡ 375e1fc0-0c3f-510f-82c1-972b8ae6a20e
#=
Função para alternar automaticamente os logótipos consoante o navegador esteja, ou não, em "modo escuro".
Cada imagem pode também funcionar como ligação, aberta num novo separador.

Fonte: R. Luís, "Notebooks Computacionais Aplicados a Máquinas Eléctricas II", ISEL, https://ricardo-luis.github.io/me-2/
(código Julia sob licença MIT; desenvolvido pelo autor com apoio de GenAI - DeepSeek Chat, setembro de 2025)
=#

function logo_adaptativo(logos::Dict, links::Dict=Dict(); default_logo=first(keys(logos)))
    # Configuração inicial
    config = logos[default_logo]
    light = config.light
    dark = config.dark
    height = config.height
    url = get(links, default_logo, nothing)

    # Serialização segura dos dados
    logos_js = join([
        "\"$k\":{\"light\":\"$(v.light)\",\"dark\":\"$(v.dark)\",\"height\":$(v.height)}"
        for (k,v) in logos
    ], ",")

    links_js = join(["\"$k\":\"$v\"" for (k,v) in links], ",")

    # HTML/JS com template seguro
    return HTML("""
    <script>
    (function() {
        const container = document.currentScript.parentElement;
        const logos = {$logos_js};
        const links = {$links_js};

        const img = document.createElement('img');
        img.height = $(height);
        img.style.transition = 'opacity 0.3s';
        $(url !== nothing ? "img.style.cursor = 'pointer';" : "")

        function update() {
            const isDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
            const logoName = img.getAttribute('data-logo') || '$default_logo';
            const logo = logos[logoName];

            img.src = isDark ? logo.dark : logo.light;
            img.height = logo.height;
            img.style.opacity = 0;
            setTimeout(() => img.style.opacity = 1, 100);
        }

        $(url !== nothing ? "img.onclick = () => window.open(links[img.getAttribute('data-logo') || '$default_logo'], '_blank');" : "")

        window.matchMedia('(prefers-color-scheme: dark)')
             .addEventListener('change', update);

        update();
        container.appendChild(img);
    })();
    </script>
    """)
end;

# ╔═╡ 0b9955d8-b8b7-5c72-968e-4c9b99a58921
TwoColumnWideLeft(logo_adaptativo(my_logos, my_links, default_logo="isel"),
md"""
$$\begin{align}
\\[-5mm]
\small{\textsf{Licenciatura em Engenharia Electrotécnica}} \\
\href{https://www.isel.pt/sites/default/files/FUC_202425_3894.pdf}{\textcolor{Bittersweet}{\small{\textbf{Máquinas Eléctricas II}}}} \\
\small{\texttt{Última actualização: 30·12·2026}}
\end{align}$$
"""
)

# ╔═╡ 64a7d791-5be6-54fe-bc69-a877c004b584
md"""
# *Notebook*
"""

# ╔═╡ 4d9c8bb0-8200-5b31-be63-9da7a4f51ab2
md"""
Este relatório segue o formato dos *notebooks*[^RLuis_notebooks] da unidade curricular. Documentação das bibliotecas Julia utilizadas: [PlutoUI](https://featured.plutojl.org/basic/plutoui.jl), [PlutoTeachingTools](https://juliapluto.github.io/PlutoTeachingTools.jl/example.html), [PlutoPlotly](https://github.com/JuliaPluto/PlutoPlotly.jl).
"""

# ╔═╡ 0f0f9b75-7d95-5799-be46-90220ee834c1
begin
	# Numeração automática de figuras e tabelas: a POSIÇÃO na lista define o número.
	lista_figuras = [:fig_alternador, :fig_esq_rede, :fig_esq_mordey, :fig_esq_paralelo, :fig_chapas, :fig_mordey, :fig_painel, :fig_pq, :fig_vec4, :fig_vecpq,
		:fig_escala, :fig_mordey_aj, :fig_vteo, :fig_q, :fig_vecv, :fig_balanco, :fig_transito, :fig_regulacao, :fig_reparticao]
	lista_tabelas = [:tab_material, :tab_quad, :tab_mordey, :tab_paralelo, :tab_e0q, :tab_min, :tab_comp, :tab_balanco]

	num_fig(id) = findfirst(==(id), lista_figuras)
	num_tab(id) = findfirst(==(id), lista_tabelas)

	# Legendas com âncora e referências clicáveis no texto (como no TL1)
	leg_fig(id) = HTML("<span id='$(id)' style='display:inline-block; scroll-margin-top:480px'>Figura $(num_fig(id)):</span>")
	leg_tab(id) = HTML("<span id='$(id)' style='display:inline-block; scroll-margin-top:450px'>Tabela $(num_tab(id)):</span>")
	ref_fig(id) = HTML("<a href='#$(id)'>Figura $(num_fig(id))</a>")
	ref_tab(id) = HTML("<a href='#$(id)'>Tabela $(num_tab(id))</a>")
end;

# ╔═╡ fc0bcda3-2449-5248-8fb8-dd0f6a9efbc3
md"""
**$(leg_fig(:fig_alternador))** Alternador síncrono trifásico Leroy-Somer da gama *Partner*, a mesma do alternador ensaiado na bancada 3.
"""

# ╔═╡ d9d51799-68f3-5072-a59c-becf977a681d
md"""
## 2.1 - Esquemas de ligações

Para o TL4.1 a máquina síncrona foi ligada à rede de 400 V, 50 Hz através de um interruptor, com o painel de sincronização entre os dois lados, $(ref_fig(:fig_esq_rede)).
"""

# ╔═╡ 70991e8b-07be-53d3-a3ec-0767a6fea218
md"""
**$(leg_fig(:fig_esq_rede))** Esquema de ligações da máquina síncrona em paralelo com a rede eléctrica (TL4.1).
"""

# ╔═╡ 0ccdaf7e-c1af-5193-abac-94ac3d2e642a
md"""
Para o TL4.2 juntou-se ao mesmo veio um gerador de corrente contínua com carga, $(ref_fig(:fig_esq_mordey)).
"""

# ╔═╡ 7c953ce7-2e84-5bfe-877b-0737bb6ef0cc
md"""
**$(leg_fig(:fig_esq_mordey))** Esquema de montagem para as curvas de Mordey (TL4.2).
"""

# ╔═╡ 6db084a8-a80d-5195-9676-66a692b30ff7
md"""
No TL4.3 os alternadores das três bancadas foram ligados a um barramento comum, sem ligação à rede do laboratório, que alimenta a carga trifásica, $(ref_fig(:fig_esq_paralelo)).
"""

# ╔═╡ 038afefc-ca05-57c3-b1c8-a9fa8c797c2c
md"""
**$(leg_fig(:fig_esq_paralelo))** Esquema de ligações de três máquinas síncronas em paralelo, com carga trifásica, em rede isolada (TL4.3). Na bancada 3 a «turbina» foi o motor CA com variador de velocidade.
"""

# ╔═╡ 1223f601-25cf-5bce-aea5-00c2bd21554c
md"""
## 2.2 - Material utilizado

As chapas de características das máquinas da bancada 3 estão na $(ref_fig(:fig_chapas)) e o restante material na $(ref_tab(:tab_material)).
"""

# ╔═╡ 19577432-c856-5167-9c99-72673a961979
md"""
**$(leg_fig(:fig_chapas))** Chapas de características das máquinas da bancada 3. Da esquerda para a direita: motor CC Kaiser, alternador Leroy-Somer e motor CA Elektra.
"""

# ╔═╡ a036b012-e503-5776-bb4b-b3519cdee168
md"""
**$(leg_tab(:tab_material))** Material utilizado.
"""

# ╔═╡ d003b344-4b29-58cd-97d0-79f7379daf54
md"""
## 2.3 - Condução do trabalho

### 2.3.1 - TL4.1: ligação à rede e funcionamento nos quatro quadrantes

1. Montou-se o esquema da $(ref_fig(:fig_esq_rede)) e seleccionaram-se os alcances dos aparelhos de medida;
1. Accionou-se o grupo até à velocidade de sincronismo, 1500 rpm;
1. Aumentou-se a corrente de excitação até a tensão do alternador igualar a da rede;
1. Verificaram-se no painel as condições de paralelo: igual tensão, frequências muito próximas, a mesma sequência de fases e tensões em fase;
1. Fechou-se o interruptor no instante de sincronismo;
1. Variaram-se a excitação e a potência no veio para obter pontos nos quatro quadrantes, nos dois eixos e na origem do diagrama P–Q, registando ``I_{exc}``, ``I``, ``P`` e ``Q``.

### 2.3.2 - TL4.2: curvas de Mordey

1. Montou-se o esquema da $(ref_fig(:fig_esq_mordey)) e repetiu-se o processo de sincronização;
1. Fixou-se a potência activa em 0; 1,5; 3 e 4,5 kW, uma curva de cada vez;
1. Para cada potência variou-se ``I_{exc}`` de modo a percorrer valores inteiros da corrente do estator, dos dois lados do mínimo, sem ultrapassar a corrente nominal (12 A);
1. Registaram-se os pares ``(I_{exc}, I)``.

### 2.3.3 - TL4.3: paralelo de alternadores em rede isolada

1. As três bancadas foram levadas a 1500 rpm e 400 V e ligadas em paralelo, uma a uma, no instante de sincronismo;
1. Ligou-se uma carga indutiva de 2900 VAr, corrigiu-se a tensão e repartiu-se ``Q`` pelas três máquinas;
1. Retirou-se a carga indutiva e ligou-se uma carga resistiva de 5800 W, corrigindo a frequência, a tensão e a reactiva trocada entre máquinas;
1. Repartiu-se a potência activa: 2,9 kW na bancada 3 e 1,5 kW em cada uma das outras;
1. Voltou-se a ligar a carga de 2900 VAr. A bancada 3 ficou com toda a activa e as outras duas com a reactiva;
1. As bancadas sem activa desligaram a turbina e passaram a compensador síncrono;
1. Retirou-se toda a carga e anulou-se a reactiva nas três bancadas;
1. No fim desligou-se a turbina que restava, e os três alternadores pararam.
"""

# ╔═╡ 92fb3382-233a-5e6c-af87-c17fe638def6
md"""
**$(leg_tab(:tab_quad))** Ensaio de ligação à rede eléctrica e funcionamento nos quatro quadrantes (400 V; 1500 rpm).
"""

# ╔═╡ c0b02edd-b493-5064-be8e-1baf8ecc64de
md"""
**$(leg_tab(:tab_mordey))** Curvas de Mordey: corrente de excitação registada (mA) para cada corrente do estator, com ``P`` em kW. A 0 kW o ensaio terminou nos 11,5 A porque a excitação chegou ao limite. A folha indica ainda o ponto com ``Q=0``: $(ix_min_1) mA a 1,5 kW e $(ix_min_3) mA a 3 kW.
"""

# ╔═╡ 6b0518bd-e102-5f35-9579-71e380ece477
md"""
**$(leg_fig(:fig_mordey))** Curvas de Mordey, ``I=f(I_{exc})``, com os valores tal como foram registados.
"""

# ╔═╡ f05da643-e79c-5a94-bcca-d2838f9617ce
md"""
!!! warning "Anomalia nos valores de excitação a 3 e 4,5 kW"
	As curvas de 3 e 4,5 kW estão deslocadas para excitações muito mais baixas do que as de 0 e 1,5 kW. O mínimo devia deslocar-se para a direita quando ``P`` aumenta. Não ficou registada nenhuma mudança de aparelho ou de alcance durante o ensaio. Os valores mantêm-se aqui como foram anotados. A anomalia é analisada na [secção 4.3.2](#sec432), onde o cursor da $(ref_fig(:fig_mordey_aj)) permite ver o efeito de um factor sobre a excitação.
"""

# ╔═╡ 0d50cdac-0efc-5a48-9e82-67129ca3702a
md"""
## 3.3 - TL4.3: paralelo de alternadores em rede isolada

A $(ref_tab(:tab_paralelo)) junta os registos das bancadas 3 e 5, ordenados pela sequência de manobras. A bancada 4 registou as manobras por escrito e os valores em fotografias a que não se teve acesso. Dela só se conhecem os valores escritos nas notas.
"""

# ╔═╡ 54de772f-5081-5a85-81db-962c33680885
md"""
**$(leg_tab(:tab_paralelo))** Paralelo de três alternadores: registos das bancadas 3 (B3) e 5 (B5) e notas da bancada 4 (B4). ``P<0`` significa que a máquina absorve potência activa.
"""

# ╔═╡ 76f4c86f-68dd-581a-8aa4-79c3963a3cbd
md"""
**$(leg_fig(:fig_painel))** Painel de sincronização com as lâmpadas ligadas em focos girantes: fora do sincronismo (à esquerda) e muito perto dele (à direita).
"""

# ╔═╡ fb99b647-b974-5d59-b0de-72414a6dd396
md"""
Nas duas fotografias da $(ref_fig(:fig_painel)) as tensões são iguais, perto de 400 V, e as frequências rondam os 50 Hz. A diferença está na fase. À esquerda o ponteiro do sincronoscópio aponta para baixo e a lâmpada ``L_1``, ligada entre fases homólogas, está acesa: as tensões estão quase em oposição. À direita ``L_1`` está apagada, ``L_2`` e ``L_3`` (ligadas entre fases trocadas) brilham por igual e o ponteiro está quase no topo. O fecho faz-se quando o ponteiro passa na vertical, com rotação lenta.

O valor eficaz da tensão entre contactos homólogos, com tensões iguais e desfasamento ``\delta``, é

```math
\Delta U = 2\,U_f\,\sin\frac{\delta}{2}
```

No pior caso, ``\delta = 180°``, ``\Delta U`` é o dobro da tensão por fase, $(round(Int, 2U_f)) V. Desprezando a impedância da rede, a corrente inicial seria cerca de duas vezes a do curto-circuito trifásico medida no TL5, com um binário transitório violento no veio.

Se as tensões e as frequências fossem acertadas sem verificar a sequência de fases, uma das fases podia estar em concordância, mas as outras duas ficariam a 120°. Nessas fases teríamos ``\Delta U = \sqrt{3}\,U_f = `` $(round(Int, √3*U_f)) V, e nenhum instante serviria para fechar o interruptor. As lâmpadas denunciam o erro: na montagem de focos girantes passam a acender e a apagar as três ao mesmo tempo, em vez de rodarem.
"""

# ╔═╡ 656465d5-8124-5c20-9745-26b03d1e9ea3
md"""
**$(leg_fig(:fig_pq))** Pontos de funcionamento do TL4.1 no diagrama P–Q (numeração da $(ref_tab(:tab_quad))).
"""

# ╔═╡ 697a9395-80c6-5541-9bef-2b0c4b5ec86e
md"""
Os nove pontos da $(ref_fig(:fig_pq)) cobrem os quatro quadrantes, os dois eixos e a origem. No eixo horizontal (pontos 1 e 2) ``P=0`` e a máquina trabalha como compensador síncrono. No eixo vertical (pontos 3 e 4) o factor de potência é unitário. Na origem (ponto 0) a máquina flutua na rede: ``E_0\approx U`` e a corrente devia ser nula. Os 0,5 A medidos correspondem a cerca de $(round(Int, √3*U_N*0.5)) VA, abaixo do que os medidores de ``P`` e ``Q`` permitiram distinguir de zero.

A excitação acompanha ``Q``. Os três pontos com ``Q=+1`` kvar têm ``I_{exc}`` entre 0,924 e 0,968 A, os três com ``Q=0`` entre 0,769 e 0,823 A, e os três com ``Q=-1`` kvar entre 0,643 e 0,698 A. As gamas não se sobrepõem, ou seja, ``I_{exc}`` controla a potência reactiva quer a máquina seja motor, quer seja alternador ou compensador.
"""

# ╔═╡ 9abd3464-d95f-5613-b0b5-87d1c5b6b4d4
md"""
**$(leg_tab(:tab_e0q))** Corrente calculada a partir de ``P`` e ``Q``, força electromotriz e ângulo de carga nos nove pontos.
"""

# ╔═╡ f346d016-0cd1-57a6-8ff1-6de423fba610
md"""
**$(leg_fig(:fig_vec4))** Diagramas vectoriais nos quatro quadrantes (pontos 5 a 8), dispostos como no diagrama P–Q.
"""

# ╔═╡ 4f33c3b2-f236-530c-8d67-242388049622
md"""
**$(leg_fig(:fig_vecpq))** Diagramas vectoriais com factor de potência unitário (pontos 3 e 4) e como compensador síncrono (pontos 1 e 2).
"""

# ╔═╡ 851b5df4-ade8-5019-b87e-af7b588a8172
md"""
Na $(ref_fig(:fig_vec4)) a posição vertical da extremidade de ``\overline{E}_0`` é dada por ``E_0\sin\delta = X_s P/(3U_f)`` e a horizontal por ``E_0\cos\delta - U_f = X_s Q/(3U_f)``. Mudar de alternador para motor inverte ``\delta`` sem alterar ``E_0``. Mudar de sub para sobreexcitado alonga ``\overline{E}_0`` para lá da vertical da extremidade de ``\overline{U}``.

O carácter da corrente depende de quem se toma como referência. Sobreexcitada, a máquina fornece reactiva: como alternador a corrente vem atrasada em relação à tensão, tal como para uma carga indutiva; vista da rede, como motor ou compensador, comporta-se como um condensador. Subexcitada, absorve reactiva e o carácter inverte-se.

Com ``P=0`` ($(ref_fig(:fig_vecpq))) os vectores ``\overline{U}``, ``jX_s\overline{I}`` e ``\overline{E}_0`` são colineares e a corrente fica a ±90° da tensão. O ponto 1 é sobreexcitado e o ponto 2 subexcitado, quer se parta do funcionamento como alternador, quer como motor.
"""

# ╔═╡ d044bf67-b9be-523c-a3f0-c204d4040eb5
md"""
**$(leg_fig(:fig_escala))** Força electromotriz calculada em função da excitação, com os valores registados. O cursor multiplica a excitação das séries de 3 e 4,5 kW por um factor.
"""

# ╔═╡ 8e758af2-cda5-50ed-a2da-40167d1fd444
md"""
**$(leg_fig(:fig_mordey_aj))** Curvas de Mordey com a excitação das séries de 3 e 4,5 kW tal como foi registada (factor 1). O cursor multiplica-a por um factor entre 1 e 3,5; as séries de 0 e 1,5 kW não mudam.
"""

# ╔═╡ f1eff95d-51a3-5647-80d6-18f104317b48
md"""
**$(leg_fig(:fig_vteo))** Curvas de Mordey: pontos medidos, com a excitação registada, curvas previstas pelo modelo de pólos lisos (linhas) e linha de excitação óptima, ``\cos\varphi=1``. Os cursores aplicam o factor às séries de 3 e 4,5 kW e desenham a previsão para outra potência.
"""

# ╔═╡ 94cd83cd-0412-5c64-a46a-cb8d108e8805
md"""
**$(leg_tab(:tab_min))** Vértices das curvas de Mordey. A 3 e 4,5 kW, ``I_{exc}`` é a média dos dois pontos de menor corrente. A coluna «× 2,5» mostra o valor com o factor sugerido pelos dados.
"""

# ╔═╡ 43219c17-798f-5b9d-b44d-4839af88ff2d
md"""
**$(leg_fig(:fig_q))** Potência reactiva calculada, ``Q=\pm\sqrt{S^2-P^2}``, em função da excitação registada. O cursor aplica o factor às séries de 3 e 4,5 kW.
"""

# ╔═╡ 1b28e192-4b6c-5427-b35f-f3883ed6b279
md"""
**$(leg_tab(:tab_comp))** Decomposição da potência ao longo da curva de 1,5 kW. A 2 A, ``S`` calculada é inferior a ``P``, pelo desvio sistemático discutido na secção 4.3.3, e considerou-se ``Q=0``.
"""

# ╔═╡ 9c419827-dbc1-520e-a383-379bc4ba5746
md"""
**$(leg_fig(:fig_vecv))** Diagramas vectoriais em três pontos da curva de Mordey de 1,5 kW (corrente multiplicada por 10). O cursor percorre os pontos medidos entre 3 e 8 A; o texto refere-se aos de 4 A.
"""

# ╔═╡ 1799becf-84b8-5e7f-990c-c3c7397fa597
md"""
**$(leg_tab(:tab_balanco))** Balanço de potências por etapa (kW e kvar).
"""

# ╔═╡ d2f8931d-8521-5d75-b9a3-ba2589326359
md"""
**$(leg_fig(:fig_balanco))** Repartição das potências activa e reactiva pelas três bancadas em cada etapa. A bancada 4 está em tom mais claro (ver 4.4.1).
"""

# ╔═╡ f0c5a8cc-b3a3-542a-9b53-92371b16fb0f
md"""
**$(leg_fig(:fig_transito))** Potências activa e reactiva de cada bancada em cada etapa, lado a lado, e o seu trânsito entre as máquinas, o barramento e a carga. O sentido das setas é o do trânsito e a espessura cresce com a potência. A bancada 4 está em tom mais claro (ver 4.4.1). O cursor percorre as nove etapas.
"""

# ╔═╡ 9011898f-0f97-587c-a376-197939ece3e0
md"""
### 4.4.2 - Regulação da frequência e da tensão

Cada alternador tem uma característica ``f=\mathrm{f}(P)``, imposta pela turbina, e outra ``U=\mathrm{f}(Q)``, imposta pela excitação, ambas decrescentes[^RLuis_paralelo]. Quando a carga aumenta, o ponto comum desce ao longo dessas rectas. Para o repor é preciso subir as características de **todas** as máquinas: a velocidade para corrigir ``f``, a excitação para corrigir ``U``.

A $(ref_fig(:fig_regulacao)) ilustra o processo com as cargas do ensaio. O alternador 1 é a bancada 3 e o alternador 2 representa as outras duas. Os declives (2 Hz para 7 kW e 40 V para 5,4 kvar) são valores escolhidos para o exemplo, porque o estatismo não foi medido.
"""

# ╔═╡ 0b515008-e01b-5f38-8d15-cc10a92876c9
md"""
**$(leg_fig(:fig_regulacao))** Regulação de ``f`` e ``U`` após um aumento de carga (exemplo calculado): a tracejado, o ponto a que o sistema desce sem actuar nos reguladores; a cheio, depois de subir as duas características.
"""

# ╔═╡ 7194f3fc-3047-502b-9435-61470d47a81f
md"""
### 4.4.3 - Repartição de carga

Para transferir carga entre alternadores sem alterar ``f`` nem ``U``, os reguladores actuam em sentidos opostos: sobe-se a característica da máquina que deve receber carga e desce-se a da outra. A $(ref_fig(:fig_reparticao)) aplica esta regra a duas manobras do ensaio.
"""

# ╔═╡ 7735b27f-8e0b-52d7-9021-44a6ad2d3a4b
md"""
**$(leg_fig(:fig_reparticao))** Alteração da repartição de carga com ``f`` e ``U`` constantes: antes (tracejado) e depois (cheio). As potências são as do ensaio e os declives os do exemplo anterior.
"""

# ╔═╡ f0c11e0c-b218-5af3-9388-08d8632f9537
begin
	# Imagens deste relatório: pasta "images" junto ao notebook ou, em alternativa, repositório no GitHub
	url_imagens_gerais = "https://raw.githubusercontent.com/gualdrapa/ISEL_ME-2/main/images/"
	url_imagens_tl4 = "https://raw.githubusercontent.com/gualdrapa/ISEL_ME-2/main/TL4/images/"
	function fonte_imagem(nome)
		f = joinpath(@__DIR__, "images", nome)
		isfile(f) || return url_imagens_tl4 * nome
		tipo = endswith(nome, ".png") ? "png" : "jpeg"
		return "data:image/$(tipo);base64," * base64encode(read(f))
	end
	imagem(nome, alt; largura=600) = HTML("<div style='text-align:center'><img src='$(fonte_imagem(nome))' alt='$(alt)' style='max-width:100%; width:$(largura)px'></div>")
end;

# ╔═╡ 002e1044-9f21-5414-8c78-d39e6eaa79f3
imagem("alternador_leroy-somer.jpg", "Alternador síncrono Leroy-Somer"; largura=380)

# ╔═╡ 4008290a-96e6-5406-affe-ecf7309f5d82
imagem("esquema_rede.png", "Máquina síncrona em paralelo com a rede"; largura=690)

# ╔═╡ 6059b532-d412-5cb7-b8fa-f8ccc871f9fa
imagem("esquema_mordey.png", "Montagem para as curvas de Mordey"; largura=640)

# ╔═╡ 3a27fc72-0545-53e1-9d50-2e28b8992c5d
imagem("esquema_paralelo.png", "Três alternadores em paralelo em rede isolada"; largura=690)

# ╔═╡ 2531324a-36d6-5317-852a-9d3f8b808e92
HTML("""
<div style="display: flex; justify-content: space-between; align-items: center; gap: 10px;">
    <img src='$(url_imagens_gerais)bancada-3_motor-cc.jpg' alt='Motor CC Kaiser' style='max-width: 27%; width: auto;'>
    <img src='$(url_imagens_gerais)bancada-3_alternador.jpg' alt='Alternador Leroy Somer' style='max-width: 39%; width: auto;'>
    <img src='$(url_imagens_gerais)bancada-3_motor-ca.jpg' alt='Motor CA Elektra' style='max-width: 27%; width: auto;'>
</div>
""")

# ╔═╡ 11a05060-b746-592a-bbb7-cc4cbce38b64
HTML("""
<div style="display: flex; justify-content: space-between; align-items: center; gap: 10px;">
    <img src='$(fonte_imagem("painel_fora_sincronismo.jpg"))' alt='Painel fora do sincronismo' style='max-width: 49%; width: auto;'>
    <img src='$(fonte_imagem("painel_sincronismo.jpg"))' alt='Painel próximo do sincronismo' style='max-width: 49%; width: auto;'>
</div>
""")

# ╔═╡ 06e98509-07ed-51c8-baab-588e3cd17508
begin
	# Número em texto com vírgula decimal, arredondado a d casas (opcional)
	vg(x::AbstractString, d=nothing) = x
	function vg(x, d=nothing)
		y = d === nothing ? x : (d == 0 ? round(Int, x, RoundNearestTiesAway) : round(x, digits=d))
		return replace(string(y), "." => ",", "-" => "−")
	end

	# Tabela a partir de pares "título" => coluna
	function tabela(pares...)
		cab = "| " * join(first.(pares), " | ") * " |\n"
		sep = "|" * join([eltype(p[2]) <: AbstractString && !occursin("(s", p[1]) ? ":--" : ":-:" for p in pares], "|") * "|\n"
		lin = join(["| " * join([vg(p[2][i]) for p in pares], " | ") * " |\n" for i in 1:length(pares[1][2])])
		return Markdown.parse(cab * sep * lin)
	end
end;

# ╔═╡ a6645ab3-41cd-5859-b721-009afd1e6a80
tabela("Ponto" => 0:8, "I_exc [A]" => Iexc_q, "I [A]" => I_q, "P [kW]" => P_q, "Q [kvar]" => Q_q, "Funcionamento (quadrante)" => modo_q)

# ╔═╡ 71e75e9b-cda3-5828-94f4-ddb85d5049e3
let
	Is = Any[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 11.5, 12]
	col(I, ix) = [(k = findfirst(==(i), I); k === nothing ? "-" : string(ix[k])) for i in Is]
	tabela("I [A]" => Is, "P=0 (sobre)" => col(I_m0, ix_m0),
		"P=1,5 (sub)" => col(I_m1s, ix_m1s), "P=1,5 (sobre)" => col(I_m1e, ix_m1e),
		"P=3 (sub)" => col(I_m3s, ix_m3s), "P=3 (sobre)" => col(I_m3e, ix_m3e),
		"P=4,5 (sub)" => col(I_m4s, ix_m4s), "P=4,5 (sobre)" => col(I_m4e, ix_m4e))
end

# ╔═╡ 3efe78b7-a553-5c26-b0d3-f7409bfe810f
tabela("Etapa" => etapa, "P B3 [kW]" => P_b3, "Q B3 [kvar]" => Q_b3, "I B3 [A]" => I_b3,
	"P B5 [kW]" => P_b5, "Q B5 [kvar]" => Q_b5, "Notas da B4" => nota_b)

# ╔═╡ afad9be9-8d46-5c8c-9595-f4cba61e3721
md"""
### 4.2.2 - Verificação dos valores e força electromotriz

Com o modelo de pólos lisos e ``R\approx 0``, como sugere o enunciado, a corrente e a força electromotriz por fase são

```math
\overline{I} = \frac{P - jQ}{3\,U_f} \qquad\qquad \overline{E}_0 = \overline{U} + jX_s\,\overline{I}
```

Usa-se ``X_s`` = $(vg(Xs, 1)) Ω, valor obtido das curvas de Mordey na [secção 4.3.1](#sec431).
"""

# ╔═╡ 70e39bf6-6899-55ff-bee0-35faa8407da1
md"""
Obtém-se uma potência reactiva absorvida de $(vg(Q_x, 0)) VAr e uma reactância ``X_s`` ≈ $(vg(Xs, 1)) Ω. No TL5, a corrente permanente do curto-circuito deu ``X_d`` ≈ 22 Ω para o mesmo alternador. Os dois ensaios são independentes e concordam.

Este ponto mostra também a saliência do rotor. Sem excitação, uma máquina de pólos lisos não teria binário e perderia o sincronismo. Aqui sustentou 1,5 kW graças à potência de relutância[^Fitzgerald],

```math
P_{rel} = \frac{U^2}{2}\left(\frac{1}{X_q}-\frac{1}{X_d}\right)\sin 2\delta
```

Para que ``P_{rel}`` chegue a 1,5 kW é preciso que ``X_q`` seja inferior a cerca de $(vg(Xq_max, 0)) Ω (desprezando o magnetismo remanescente), o que está de acordo com um rotor de pólos salientes. Pela mesma razão, o valor de ``X_s`` acima é uma aproximação por defeito de ``X_d``.
"""

# ╔═╡ abedbe98-4d20-551f-bb4e-d950a623c536
md"""
Levando o cursor a $(vg(k_exc)), as curvas tomam o aspecto esperado. Ficam encaixadas umas nas outras, com as de maior potência por cima, e o vértice desloca-se para a direita quando ``P`` aumenta: cerca de $(vg(ix_m1s[1], 0)) mA a 1,5 kW, $(vg(k_exc * (ix_m3s[1] + ix_m3e[1]) / 2, 0)) mA a 3 kW e $(vg(k_exc * (ix_m4s[1] + ix_m4e[1]) / 2, 0)) mA a 4,5 kW. Os ramos sobreexcitados aproximam-se entre si para correntes altas, onde a componente reactiva domina.

O factor é uma **hipótese**, deduzida dos próprios dados. A $(ref_fig(:fig_mordey)) e as que se seguem mostram os valores registados, e o factor só é aplicado quando se mexe no cursor. Para excitações muito baixas o acordo é pior, porque aí o binário de relutância pesa e o modelo de pólos lisos atribui a ``E_0`` um valor superior ao real.
"""

# ╔═╡ d0d22447-e4c6-5246-bc1a-263b00c2da6d
md"""
### 4.3.3 - Curvas medidas e curvas teóricas

Com ``X_s`` e ``E_0=f(I_{exc})`` conhecidos, a curva V de qualquer potência pode ser prevista[^RLuis_vcurves]:

```math
\sin\delta = \frac{X_s P}{3 U_f E_0} \qquad I_a = \frac{P}{3U_f} \qquad I_r = \frac{E_0\cos\delta - U_f}{X_s} \qquad I = \sqrt{I_a^2 + I_r^2}
```

As curvas de 0 e 1,5 kW serviram para o ajuste e por isso coincidem com os pontos quase por construção. As de 3 e 4,5 kW são uma verdadeira previsão, a comparar com os pontos medidos. Com os valores registados não coincidem; a comparação faz sentido com o cursor em $(vg(k_exc)).
"""

# ╔═╡ 8a8ed6da-4365-534c-8bf7-671fd87d74ea
md"""
No vértice de cada curva ``Q=0`` e a corrente só tem componente activa, ``I=P/(\sqrt{3}\,U)``. As correntes mínimas da $(ref_tab(:tab_min)) ficam abaixo deste valor, o que a 400 V não é fisicamente possível, e a diferença é de 8 % nas três potências. Um desvio tão constante indica um erro sistemático: ou o amperímetro indicava cerca de 8 % a menos, ou a tensão era cerca de 8 % superior a 400 V, ou o medidor de ``P`` indicava a mais. No TL4.3 a corrente da bancada 3 mostra um desvio do mesmo sinal ([secção 4.4.1](#sec441)). A estimativa de ``X_s`` passaria para cerca de 20 Ω no primeiro caso e 23 Ω no segundo, e as conclusões não mudam.

A linha de excitação óptima inclina-se para a direita: quanto maior for a potência activa, maior tem de ser ``E_0`` para manter ``\cos\varphi=1``, porque ``E_0^2=U_f^2+(X_sI)^2``. Os vértices registados deslocam-se no sentido contrário. Com o factor de $(vg(k_exc)) seguem a tendência prevista.

Com esse factor, o ramo sobreexcitado de 3 e 4,5 kW fica próximo da previsão. O subexcitado afasta-se mais, sobretudo a 4,5 kW. Alguns pontos medidos vão além do limite em que as linhas do modelo terminam (``\delta=90°``). A máquina real manteve-se em sincronismo nessa zona, com a ajuda do binário de relutância que o modelo de pólos lisos ignora.
"""

# ╔═╡ ac1c163d-fa80-5931-8318-7352607aaa06
begin
	P_b4 = round.(P_c .- P_b3 .- P_b5, digits=2) .+ 0.0
	Q_b4 = round.(Q_c .- Q_b3 .- Q_b5, digits=2) .+ 0.0
	Icalc_b3 = round.(hypot.(P_b3, Q_b3) .* 1000 ./ (√3 * U_N), digits=2)
	tabela("Etapa" => etapa, "P carga [kW]" => P_c, "P B3" => P_b3, "P B4" => P_b4, "P B5" => P_b5,
		"Q carga [kvar]" => Q_c, "Q B3" => Q_b3, "Q B4" => Q_b4, "Q B5" => Q_b5)
end

# ╔═╡ 236aa4a8-bb05-5d5f-a36c-d0d18b99510d
md"""
Os valores calculados na $(ref_tab(:tab_balanco)) concordam com o que a bancada 4 anotou. Na etapa 2 obtém-se $(vg(Q_b4[2])) kvar, contra os 1000 VAr escritos. Na etapa 3 o cálculo dá $(vg(Q_b4[3])) kvar, e a nota diz «Q capacitiva». Na etapa 5 obtém-se $(vg(P_b4[5])) kW, contra os 1500 W pretendidos.

A etapa 6 é a que fecha pior: sobram $(vg(abs(P_b4[6]))) kW. A carga é resistiva, e o seu consumo cresce com o quadrado da tensão. Como a tensão estava acima de 400 V (foi preciso baixar a excitação), os 5,8 kW nominais subestimam a carga. Uma tensão 5 % acima bastaria para a levar a $(vg(5.8*1.05^2, 1)) kW.

Na bancada 3 a corrente medida ficou sempre abaixo da calculada a 400 V a partir de ``P`` e ``Q``: por exemplo, 8,5 A contra $(vg(Icalc_b3[7])) A na etapa 7 e 4 A contra $(vg(Icalc_b3[5])) A na etapa 5. O desvio tem sempre o mesmo sinal, o que sugere um erro sistemático de leitura ou uma tensão superior a 400 V. A tensão não foi registada em cada etapa, pelo que não é possível decidir.
"""

# ╔═╡ d398f334-3b15-5ad2-a765-8434fb41513c
md"""
### 4.4.4 - Funcionamento como compensador síncrono

Na etapa 6 toda a potência activa passou para a bancada 3 e as outras duas ficaram apenas com a reactiva. Na etapa 7 desligaram as respectivas turbinas e continuaram em sincronismo, como motores síncronos em vazio sobreexcitados. A bancada 5 passou de 0 para −0,4 kW e manteve os 1,6 kvar. O medidor mudou de indutivo para capacitivo: uma máquina que absorve ``P`` e fornece ``Q`` é vista pela rede como um condensador com perdas.

O custo desta função é pequeno. Na etapa 7 a bancada 3 fornecia 6,5 kW para uma carga de 5,8 kW. Os $(vg(P_b3[7] - P_c[7], 1)) kW de diferença alimentavam as perdas dos dois compensadores, 0,4 kW na bancada 5 e cerca de $(vg(abs(P_b4[7]))) kW na bancada 4. No fim, sem carga, a bancada 3 ainda fornecia 0,75 kW: «é o que as outras bancadas estão a consumir».

Libertada da reactiva, a bancada 3 trabalhou com ``\cos\varphi=1`` e pôde entregar 6,5 kW, perto dos 7 kW da chapa. Se tivesse também de fornecer os 2,9 kvar, a potência aparente subiria para $(vg(hypot(6.5, 2.9), 1)) kVA.

Ao retirar a carga (etapa 8), os compensadores continuaram por instantes sobreexcitados. A bancada 3 registou 2,5 kvar sem haver carga na rede. Pelo balanço, só podia estar a absorver a reactiva que os outros forneciam, e por isso se atribuiu sinal negativo a este valor.

A última manobra mostra o limite do compensador. Quando se desligou a única turbina activa, os três alternadores pararam: um compensador síncrono regula a tensão, mas não fornece a potência activa que mantém a frequência.
"""

# ╔═╡ 502cff79-e3ea-5e47-bd59-37666daa111e
begin
	# Corrente e f.e.m. por fase (fasores), P em kW e Q em kvar, convenção de gerador
	corrente(P, Q) = (P - im * Q) * 1000 / (3U_f)
	fem(P, Q) = U_f + im * Xs * corrente(P, Q)

end;

# ╔═╡ 94f12a78-ac82-5711-8218-c53715c7b251
begin
	Icalc_q = @. hypot(P_q, Q_q) * 1000 / (√3 * U_N)
	E0_q    = [abs(fem(P_q[k], Q_q[k])) for k in 1:9]
	δ_q     = [rad2deg(angle(fem(P_q[k], Q_q[k]))) for k in 1:9]
	tabela("Ponto" => 0:8, "I medida [A]" => I_q, "I calculada [A]" => round.(Icalc_q, digits=2),
		"E₀ [V/fase]" => round.(Int, E0_q), "δ [°]" => round.(δ_q, digits=1) .+ 0.0, "I_exc [A]" => Iexc_q,
		"E₀/I_exc [V/A]" => round.(Int, E0_q ./ Iexc_q))
end

# ╔═╡ 5e93e7bb-1f45-585d-adfc-786783c36898
md"""
Na $(ref_tab(:tab_e0q)) a corrente medida fica, em quase todos os pontos, acima da calculada, até $(vg(maximum(I_q .- Icalc_q), 2)) A. ``P`` e ``Q`` foram acertados para valores redondos (0 ou ±1), e um desvio de 0,3 a 0,4 kW ou kvar nas leituras chega para explicar esta diferença.

A razão ``E_0/I_{exc}`` varia pouco, entre $(round(Int, minimum(E0_q ./ Iexc_q))) e $(round(Int, maximum(E0_q ./ Iexc_q))) V/A. A força electromotriz calculada só a partir de ``P`` e ``Q`` é, portanto, quase proporcional à excitação medida, como seria de esperar numa zona pouco saturada. O ângulo de carga é positivo como alternador, negativo como motor e nulo quando ``P=0``.
"""

# ╔═╡ bf7abfc7-13c1-5cc2-8965-0a125108477d
begin
	# Q (kvar) e E₀ (V/fase) a partir de P (kW), I (A) e do ramo (+1 sobreexcitado, −1 subexcitado)
	Q_ramo(P, I, s) = s * √max((√3 * U_N * I / 1000)^2 - P^2, 0.0)
	E0_ramo(P, I, s) = abs(fem(P, Q_ramo(P, I, s)))

	E_m0  = E0_ramo.(0.0, I_m0, 1)
	E_m1s = E0_ramo.(1.5, I_m1s, -1);  E_m1e = E0_ramo.(1.5, I_m1e, 1)
	E_m3s = E0_ramo.(3.0, I_m3s, -1);  E_m3e = E0_ramo.(3.0, I_m3e, 1)
	E_m4s = E0_ramo.(4.5, I_m4s, -1);  E_m4e = E0_ramo.(4.5, I_m4e, 1)

	# Curva de referência E₀ = f(Iexc), Iexc em A, com os pontos de 0 e 1,5 kW
	x_ref = vcat(ix_m0, ix_m1s, ix_m1e[2:end]) ./ 1000
	y_ref = vcat(E_m0, E_m1s, E_m1e[2:end])
	c_ref = [ones(length(x_ref)) x_ref x_ref.^2 x_ref.^3] \ y_ref
	E0_ref(x) = c_ref[1] + c_ref[2]*x + c_ref[3]*x^2 + c_ref[4]*x^3
	rms_ref = √(sum((E0_ref.(x_ref) .- y_ref).^2) / length(x_ref))

	# Factor que melhor faz coincidir cada série com a curva de referência
	erro_k(k, ix, E) = √(sum((E0_ref.(k .* ix ./ 1000) .- E).^2) / length(E))
	ks = 1:0.01:4
	k3 = ks[argmin([erro_k(k, vcat(ix_m3s, ix_m3e), vcat(E_m3s, E_m3e)) for k in ks])]
	k4 = ks[argmin([erro_k(k, vcat(ix_m4s, ix_m4e), vcat(E_m4s, E_m4e)) for k in ks])]
	k_min = ix_m1s[1] / ix_min_1        # razão entre as duas leituras do mínimo a 1,5 kW
end;

# ╔═╡ 75d665c0-65cd-5092-adba-40f3b27b44e8
md"""
Os pontos de 0 e 1,5 kW definem a mesma curva, com um desvio eficaz de $(vg(rms_ref, 0)) V, incluindo a curvatura da saturação acima de cerca de 1 A. Os de 3 e 4,5 kW, tal como foram registados, ficam fora dela, como mostra a $(ref_fig(:fig_escala)): dariam mais de 400 V por fase com 0,7 A, quando a mesma excitação a 1,5 kW dá menos de 200 V. A máquina é a mesma, portanto o problema está na escala da leitura.

O factor que melhor leva cada série à curva comum é $(vg(k3)) a 3 kW e $(vg(k4)) a 4,5 kW. A própria folha de registo dá uma terceira estimativa. O mínimo a 1,5 kW aparece duas vezes, com $(ix_m1s[1]) mA na curva e $(ix_min_1) mA no «ponto mínimo (kvar = 0)», e a razão entre os dois é $(vg(k_min, 2)). As três estimativas apontam para um factor de 2,5. Com o cursor nesse valor, os pontos de todas as séries juntam-se à mesma curva.

O desvio deve-se provavelmente a um erro no ensaio ou no registo dos dados, por exemplo uma mudança de aparelho, de alcance ou de ligação na medida de ``I_{exc}`` depois da curva de 1,5 kW que não foi anotada. A $(ref_fig(:fig_mordey_aj)) parte dos valores registados e permite aplicar o factor.
"""

# ╔═╡ d8f785ad-433a-5a24-adb9-78d24f72a38b
begin
	# I (A) previsto para P (kW) e Iexc (A); NaN para lá do limite de estabilidade do modelo
	function I_teo(P, x)
		E = E0_ref(x)
		s = Xs * P * 1000 / (3 * U_f * E)
		(E <= 0 || s > 1) && return NaN
		return hypot(P * 1000 / (3U_f), (E * √(1 - s^2) - U_f) / Xs)
	end
	# Excitação óptima (Q = 0): E₀² = U² + (Xs·I)²
	function iexc_opt(P)
		E = hypot(U_f, Xs * P * 1000 / (3U_f))
		xs = 0.5:0.0005:2.0
		return xs[argmin(abs.(E0_ref.(xs) .- E))]
	end
	P_opt = 0:0.25:4.75
	x_opt = iexc_opt.(P_opt)
	I_opt = P_opt .* 1000 ./ (3U_f)
end;

# ╔═╡ 5b3045f9-7d21-56da-8aec-c1ccf0e5f511
let
	Pn = [1.5, 3.0, 4.5]
	Imin = [2.0, 4.0, 6.0]
	xm = [ix_m1s[1], (ix_m3s[1] + ix_m3e[1]) / 2, (ix_m4s[1] + ix_m4e[1]) / 2] ./ 1000
	tabela("P [kW]" => Pn, "I mínima medida [A]" => Imin, "P/(√3 U) [A]" => round.(Pn .* 1000 ./ (√3 * U_N), digits=2),
		"I_exc registada [A]" => round.(xm, digits=2), "I_exc × 2,5 [A]" => ["-", vg(k_exc * xm[2], 2), vg(k_exc * xm[3], 2)],
		"I_exc óptima prevista [A]" => round.(iexc_opt.(Pn), digits=2))
end

# ╔═╡ 85a261a3-b25d-5e9e-8145-ca16e722f275
let
	Ii = [2, 5, 8, 11]
	S = √3 .* U_N .* Ii ./ 1000
	Qv = Q_ramo.(1.5, Ii, 1)
	tabela("I [A]" => Ii, "S [kVA]" => round.(S, digits=2), "P [kW]" => fill(1.5, 4), "Q [kvar]" => round.(Qv, digits=2),
		"cos φ" => round.(min.(1.5 ./ S, 1.0), digits=2),
		"I_exc sub [mA]" => [ix_m1s[findfirst(==(i), I_m1s)] for i in Ii], "I_exc sobre [mA]" => [ix_m1e[findfirst(==(i), I_m1e)] for i in Ii])
end

# ╔═╡ 8fd95037-fa2e-5a8d-8c15-0a294f3b2402
md"""
Ao longo de uma curva V a potência activa não muda, porque o binário no veio está fixo. O que cresce para um lado e para o outro do vértice é ``Q``, e com ela ``S`` e a corrente. Na $(ref_tab(:tab_comp)), entre 2 e 11 A a potência aparente passa de 1,4 para 7,6 kVA e o factor de potência cai de 1 para 0,20, sem que a máquina converta mais energia.

Na $(ref_fig(:fig_q)), ``Q`` aumenta sempre com ``I_{exc}``. As curvas de 0 e 1,5 kW quase se sobrepõem, e as de 3 e 4,5 kW juntam-se a elas com o factor de $(vg(k_exc)). É a mesma relação entre excitação e reactiva já vista nos quatro quadrantes. A curva ``P=0`` é a do compensador síncrono: toda a corrente é reactiva, e a 2040 mA a máquina fornece cerca de $(vg(Q_ramo(0.0, 11.5, 1), 1)) kvar. O ramo subexcitado desta curva não foi registado.

A excitação disponível e a corrente nominal de 12 A limitam a zona útil. Com excitação alta o limite é térmico, e com excitação baixa junta-se o da estabilidade.
"""

# ╔═╡ 4d3436a1-81c6-5041-a39c-0e66a2b8a31a
md"""
# 5 - Conclusões

O alternador da bancada 3 foi ligado à rede e operado como alternador, motor e compensador síncrono. Nos nove pontos do TL4.1 a potência reactiva seguiu a excitação e a activa seguiu a potência no veio. A força electromotriz calculada a partir de ``P`` e ``Q`` manteve-se quase proporcional à excitação medida, entre $(round(Int, minimum(E0_q ./ Iexc_q))) e $(round(Int, maximum(E0_q ./ Iexc_q))) V/A.

As curvas de Mordey têm a forma em V esperada, com o vértice 8 % abaixo de ``I=P/(\sqrt{3}\,U)``, desvio que se atribui a um erro sistemático de medida. O ponto quase sem excitação permitiu estimar ``X_s`` ≈ $(vg(Xs, 1)) Ω, valor próximo dos 22 Ω do TL5. Mostrou também que a máquina sustenta 1,5 kW só com binário de relutância, por ter pólos salientes.

As correntes de excitação registadas a 3 e 4,5 kW são incompatíveis com as restantes. Três estimativas ($(vg(k3)); $(vg(k4)) e $(vg(k_min, 2))) indicam que estão reduzidas por um factor de cerca de 2,5, provavelmente por um erro no ensaio ou no registo dos dados. Com esse ajuste as curvas ficam com o aspecto esperado, mas a correcção continua a ser uma hipótese, e só a repetição de alguns pontos a pode confirmar.

No paralelo em rede isolada, a tensão e a frequência desceram com a carga e foram repostas actuando na excitação e na velocidade. Para mudar a repartição sem as alterar, os reguladores de duas máquinas tiveram de actuar em sentidos opostos. Os registos das três bancadas são coerentes entre si: o balanço de potências concorda com as notas da bancada 4.

Com duas máquinas em compensador síncrono, a bancada 3 forneceu 6,5 kW com factor de potência unitário e as outras asseguraram a reactiva, com um consumo próprio de cerca de 0,7 kW no conjunto.

Os resultados têm três limitações principais. A tensão e a frequência não foram registadas em cada etapa do TL4.3, o que impede calcular o estatismo das máquinas. O ramo subexcitado da curva ``P=0`` não foi medido. O modelo de pólos lisos descreve mal a zona de excitação muito baixa.
"""

# ╔═╡ 2325514c-fd64-5b0a-9bcf-db2007c94082
begin
	# Séries das curvas de Mordey, usadas em todos os gráficos (aj: séries com excitação ajustável)
	cores = ["#009AFA", "#E36F47", "#3EA44E", "#C371D2"]
	function serie(nome, cor, forma, aj, P, x, I, ramo)
		return (nome=nome, cor=cor, forma=forma, aj=aj, P=P, x=x, y=I, Q=Q_ramo.(P, I, ramo), E=E0_ramo.(P, I, ramo))
	end
	ramos(sub, sobre) = vcat(fill(-1, length(sub)), fill(1, length(sobre)))
	series_mordey = [
		serie("P = 0", cores[1], "circulo", false, 0.0, ix_m0, I_m0, fill(1, length(I_m0))),
		serie("P = 1,5 kW", cores[2], "quadrado", false, 1.5, vcat(reverse(ix_m1s), ix_m1e[2:end]), vcat(reverse(I_m1s), I_m1e[2:end]), ramos(I_m1s, I_m1e[2:end])),
		serie("P = 3 kW", cores[3], "losango", true, 3.0, vcat(reverse(ix_m3s), ix_m3e), vcat(reverse(I_m3s), I_m3e), ramos(I_m3s, I_m3e)),
		serie("P = 4,5 kW", cores[4], "triangulo", true, 4.5, vcat(reverse(ix_m4s), ix_m4e), vcat(reverse(I_m4s), I_m4e), ramos(I_m4s, I_m4e))]
end;

# ╔═╡ 2fdde39f-94d4-5dce-9108-8b8b83485805
begin
	# Funções de apoio aos gráficos (PlutoPlotly)

	# Índices das séries que um cursor altera. O PlutoPlotly converte vectores de números para um formato
	# que o Plotly não aceita como lista de séries; este tipo mantém-nos como inteiros.
	struct IndicesSeries
		i::Vector{Int}
	end
	PlutoPlotly.PlotlyBase.JSON.lower(s::IndicesSeries) = s.i

	eixo(t, lim; kw...) = attr(; title=t, range=lim, showline=true, mirror=true, linecolor="black", gridcolor="#e4e4e4", ticks="outside", zeroline=false, kw...)

	function moldura(; altura, titulo="", sliders=[], kw...)
		Layout(; height=altura, title=attr(text=titulo, x=0.5, font_size=16), sliders=sliders, separators=",.", hovermode="closest",
			paper_bgcolor="white", plot_bgcolor="white", font=attr(color="black", size=12),
			legend=(titulo == "" ? attr(orientation="h", x=0.5, xanchor="center", y=1 - 30 / altura, yanchor="top", yref="container") :
				attr(orientation="h", x=0.5, xanchor="center", y=1, yanchor="bottom", bgcolor="rgba(0,0,0,0)")),
			margin=attr(l=65, r=20, t=90, b=60 + 85 * length(sliders)), kw...)
	end

	ref(letra, i) = i == 1 ? letra : "$letra$i"     # nome dos eixos do painel i

	titulo_painel(x, y, t) = attr(x=x, y=y, text=t, xref="paper", yref="paper", xanchor="center", yanchor="bottom", showarrow=false, font=attr(size=13))

	# Cursor do Plotly: `accao(v)` devolve o que muda no gráfico em cada posição. As posições
	# são todas calculadas em Julia, por isso o cursor funciona também na página HTML estática.
	function cursor(accao, vals, ini; nome, un="", casas=1, metodo="restyle", linha=1, x=0, len=1)
		attr(active=argmin(abs.(collect(vals) .- ini)) - 1, x=x, len=len, y=0, yanchor="top", pad=attr(t=55 + 85 * (linha - 1), b=5),
			currentvalue=attr(prefix=nome * ": ", suffix=" " * un, font=attr(size=14)), transition=attr(duration=0),
			steps=[(a = accao(v); attr(label=vg(Float64(v), casas), method=metodo, args=Any[a[1:end-1]..., IndicesSeries(a[end])])) for v in vals])
	end

	simbolos = Dict("circulo" => "circle", "quadrado" => "square", "losango" => "diamond", "triangulo" => "triangle-up")
	marca(s) = attr(color=s.cor, symbol=simbolos[s.forma], size=8)
	linha_mordey(s; extra="") = scatter(x=s.x, y=s.y, hovertext=string.(s.x) .* " mA", mode="lines+markers", name=s.nome, line=attr(color=s.cor), marker=marca(s),
		hovertemplate="I_exc = %{x:.0f} mA<br>I = %{y:.1f} A" * extra)
	nominal(xmax) = scatter(x=[0, xmax], y=[12, 12], mode="lines", name="I nominal", line=attr(color="gray", dash="dash", width=1), hoverinfo="skip")

	# Cursor do factor sobre I_exc das séries de 3 e 4,5 kW; em 1 ficam os valores registados
	# e o subtítulo indica a excitação resultante (gama e vértice)
	function estado(k)
		gama(sub, sobre) = "$(vg(k * minimum(sub), 0)) a $(vg(k * maximum(sobre), 0)) mA (vértice $(vg(k * (sub[1] + sobre[1]) / 2, 0)) mA)"
		return (k == 1 ? "Factor 1: valores registados" : "Factor $(vg(k, 2)) sobre a I_exc de 3 e 4,5 kW") *
			"<br>I_exc a 3 kW: $(gama(ix_m3s, ix_m3e));  a 4,5 kW: $(gama(ix_m4s, ix_m4e))"
	end
	registada(s) = string.(s.x) .* " mA"
	margem_factor(n=1) = attr(l=65, r=20, t=125, b=60 + 85n)
	function cursor_factor(titulo, indices; escala=1)
		cursor(1:0.05:3.5, 1; nome="Factor sobre I_exc (3 e 4,5 kW)", casas=2, metodo="update") do k
			[attr(x=[k * escala .* s.x for s in series_mordey[3:4]]), Dict("title.text" => titulo(k)), indices]
		end
	end
end;

# ╔═╡ 8a772397-afa5-582c-84f8-4e15241f4333
plot(vcat([linha_mordey(s) for s in series_mordey], nominal(2150)),
	moldura(altura=470, titulo="Curvas de Mordey: valores registados", xaxis=eixo("I_exc registada (mA)", [0, 2150]), yaxis=eixo("I (A)", [0, 13])))

# ╔═╡ 0e715864-100f-5a47-ae87-42d52b0e2aed
let
	raios = [scatter(x=[0, Q_q[k]], y=[0, P_q[k]], mode="lines", line=attr(color="gray", width=1, dash="dot"), hoverinfo="skip", showlegend=false) for k in 2:9]
	pontos = scatter(x=Q_q, y=P_q, mode="markers+text", text=string.(0:8), textposition="top right", textfont=attr(size=15), showlegend=false,
		marker=attr(color=cores[1], size=11),
		hovertext=["Ponto $(k-1): $(modo_q[k])<br>I = $(vg(I_q[k])) A; I_exc = $(vg(Iexc_q[k])) A" for k in 1:9],
		hovertemplate="%{hovertext}<br>P = %{y} kW; Q = %{x} kvar<extra></extra>")
	nota(x, y, t) = attr(x=x, y=y, text=t, showarrow=false, font=attr(color="gray", size=12))
	plot(vcat(raios, pontos), moldura(altura=580, titulo="Diagrama P–Q",
		xaxis=eixo("Q (kvar)", [-1.7, 1.7]; dtick=0.5, zeroline=true, zerolinecolor="black", zerolinewidth=1, constrain="domain"),
		yaxis=eixo("P (kW)", [-1.7, 1.7]; zeroline=true, zerolinecolor="black", zerolinewidth=1, scaleanchor="x", constrain="domain"),
		annotations=[nota(1, 1.5, "I: alternador<br>sobreexcitado"), nota(-1, 1.5, "II: alternador<br>subexcitado"),
			nota(-1, -1.5, "III: motor<br>subexcitado"), nota(1, -1.5, "IV: motor<br>sobreexcitado")]))
end

# ╔═╡ 97e0d163-3deb-5533-b311-a46da9ba1c14
let
	xs = 0:0.02:2.1
	aj = series_mordey[3:4]
	desvio(k) = √(sum(sum((E0_ref.(k .* s.x ./ 1000) .- s.E).^2) for s in aj) / sum(length(s.x) for s in aj))
	titulo(k) = "E₀ em função de I_exc<br><sup>$(estado(k))<br>Desvio de 3 e 4,5 kW em relação ao ajuste: $(vg(desvio(k), 0)) V</sup>"
	ajuste = scatter(x=xs, y=E0_ref.(xs), mode="lines", name="ajuste (0 e 1,5 kW)", line=attr(color="black", width=1.5, dash="dash"), hoverinfo="skip")
	pts = [scatter(x=s.x ./ 1000, y=s.E, mode="markers", name=s.nome, marker=marca(s), hovertext=registada(s), hovertemplate="I_exc = %{x:.3f} A (registada: %{hovertext})<br>E₀ = %{y:.0f} V") for s in series_mordey]
	plot(vcat(ajuste, pts), moldura(altura=670, margin=attr(l=65, r=20, t=185, b=145), titulo=titulo(1), sliders=[cursor_factor(titulo, [3, 4]; escala=1/1000)],
		xaxis=eixo("I_exc (A)", [0, 2.1]), yaxis=eixo("E₀ (V/fase)", [0, 520])))
end

# ╔═╡ 28453912-a502-5919-b387-0df20bbd3843
let
	titulo(k) = "Curvas de Mordey com factor ajustável<br><sup>$(estado(k))</sup>"
	plot(vcat([linha_mordey(s; extra="<br>I_exc registada = %{hovertext}") for s in series_mordey], nominal(2700)),
		moldura(altura=615, margin=margem_factor(), titulo=titulo(1), sliders=[cursor_factor(titulo, [2, 3])], xaxis=eixo("I_exc (mA)", [0, 2700]), yaxis=eixo("I (A)", [0, 13])))
end

# ╔═╡ 4d1a65f0-6e90-5e33-8c47-c58db1cc6e24
let
	xs = collect(0:0.005:2.1)
	titulo(k) = "Curvas de Mordey: medidas e previstas<br><sup>$(estado(k))</sup>"
	teo = [scatter(x=xs, y=I_teo.(s.P, xs), mode="lines", line=attr(color=s.cor, width=1.5), legendgroup=s.nome, showlegend=false, hoverinfo="skip") for s in series_mordey]
	pts = [scatter(x=s.x ./ 1000, y=s.y, mode="markers", name=s.nome, legendgroup=s.nome, marker=marca(s),
		hovertext=registada(s), hovertemplate="I_exc = %{x:.3f} A (registada: %{hovertext})<br>I medida = %{y:.1f} A") for s in series_mordey]
	opt = scatter(x=x_opt, y=I_opt, mode="lines", name="excitação óptima", line=attr(color="black", dash="dash", width=1.5), hoverinfo="skip")
	extra = scatter(x=xs, y=fill(NaN, length(xs)), mode="lines", name="curva adicional", line=attr(color="#444", width=3), hovertemplate="I_exc = %{x:.2f} A<br>I prevista = %{y:.1f} A")
	c = cursor(0:0.5:7, 0; nome="Curva adicional, P", un="kW", casas=1, linha=2) do P
		[attr(y=[P == 0 ? fill(NaN, length(xs)) : I_teo.(P, xs)]), [10]]
	end
	plot(vcat(teo, pts, opt, nominal(2.15), extra), moldura(altura=725, margin=margem_factor(2), titulo=titulo(1), sliders=[cursor_factor(titulo, [6, 7]; escala=1/1000), c],
		xaxis=eixo("I_exc (A)", [0, 2.15]), yaxis=eixo("I (A)", [0, 13])))
end

# ╔═╡ e3c944e2-1a52-5a6b-918d-e770a4f91960
let
	titulo(k) = "Potência reactiva ao longo das curvas V<br><sup>$(estado(k))</sup>"
	tr = [scatter(x=s.x ./ 1000, y=s.Q, mode="lines+markers", name=s.nome, line=attr(color=s.cor), marker=marca(s),
		customdata=√3 .* U_N .* s.y ./ 1000, hovertext=registada(s), hovertemplate="I_exc = %{x:.3f} A (registada: %{hovertext})<br>Q = %{y:.2f} kvar<br>S = %{customdata:.2f} kVA") for s in series_mordey]
	plot(tr, moldura(altura=605, margin=margem_factor(), titulo=titulo(1), sliders=[cursor_factor(titulo, [2, 3]; escala=1/1000)],
		xaxis=eixo("I_exc (A)", [0, 2.15]), yaxis=eixo("Q (kvar)", [-8.5, 8.5]; zeroline=true, zerolinecolor="black", zerolinewidth=1)))
end

# ╔═╡ c2120411-9a41-5524-bd43-e2674cc32c02
let
	nomes = ["bancada 3", "bancada 4", "bancada 5"]
	cor_b = [cores[1], "#b1dbb8", cores[2]]     # bancada 4 em tom mais claro
	barras(vals, i, un) = [bar(x=1:9, y=v, name=nomes[j], legendgroup=nomes[j], showlegend=(i == 1), marker_color=cor_b[j], xaxis=ref("x", i), yaxis=ref("y", i),
		hovertext=etapa, hovertemplate="%{hovertext}<br>%{y:.2f} $un") for (j, v) in enumerate(vals)]
	carga(v, i) = scatter(x=reduce(vcat, [[k - 0.42, k + 0.42, NaN] for k in 1:9]), y=reduce(vcat, [[c, c, NaN] for c in v]), mode="lines", name="carga", legendgroup="carga",
		showlegend=(i == 1), line=attr(color="black", width=2.5), xaxis=ref("x", i), yaxis=ref("y", i), hovertemplate="%{y:.1f}")
	ex(i) = eixo("Etapa", [0.4, 9.6]; dtick=1, anchor=ref("y", i))
	plot(vcat(barras([P_b3, P_b4, P_b5], 1, "kW"), carga(P_c, 1), barras([Q_b3, Q_b4, Q_b5], 2, "kvar"), carga(Q_c, 2)),
		moldura(altura=680, barmode="group", xaxis=ex(1), xaxis2=ex(2),
			yaxis=eixo("P (kW)", [-1.3, 7.5]; domain=[0.58, 1], anchor="x", zeroline=true, zerolinecolor="black", zerolinewidth=1),
			yaxis2=eixo("Q (kvar)", [-3, 3.5]; domain=[0, 0.42], anchor="x2", zeroline=true, zerolinecolor="black", zerolinewidth=1),
			annotations=[titulo_painel(0.5, 1, "Potência activa"), titulo_painel(0.5, 0.42, "Potência reactiva")]))
end

# ╔═╡ 3c1f5419-ce3b-5b42-9db7-51eebf4fc143
let
	tom = [1, 0.4, 1, 1]     # bancada 4 em tom mais claro
	corP, corQ = "#d62728", "#1f77b4"
	nomes = ["bancada 3", "bancada 4", "bancada 5", "carga"]
	Ps(i) = [P_b3[i], P_b4[i], P_b5[i], P_c[i]]
	Qs(i) = [Q_b3[i], Q_b4[i], Q_b5[i], Q_c[i]]
	valores(v) = [vg(x, 2) for x in v]
	barra(v, nome, cor, un) = bar(x=nomes, y=v, name=nome, marker=attr(color=cor, opacity=tom), text=valores(v), textposition="outside", cliponaxis=false,
		hovertemplate="%{x}: %{text} $(un)<extra></extra>")

	# Seta entre as alturas ya e yb: o sentido é o do trânsito e a espessura cresce com a potência
	function seta(x, ya, yb, v, cor, t)
		a, b = v >= 0 ? (ya, yb) : (yb, ya)
		attr(x=x, y=b, ax=x, ay=a, xref="x2", yref="y2", axref="x2", ayref="y2", text="", showarrow=true, arrowhead=2, arrowsize=0.7,
			arrowwidth=1.5 + 1.1 * abs(v), arrowcolor=cor, opacity=(abs(v) < 0.05 ? 0 : t))
	end
	nota(x, y, t; cor="black", tam=12, ancora="center", tom=1) = attr(opacity=tom, x=x, y=y, xref="x2", yref="y2", text=t, showarrow=false, xanchor=ancora, font=attr(color=cor, size=tam))
	function notas(i)
		P, Q = Ps(i), Qs(i)
		r = [titulo_painel(0.225, 1, "Potências"), titulo_painel(0.775, 1, "Trânsito de potências"), nota(0.02, 1.82, "barramento"; ancora="left")]
		for (j, x, y1, y2, yn) in ((1, 0.7, 3.3, 2.1, 3.62), (2, 2.1, 3.3, 2.1, 3.62), (3, 3.5, 3.3, 2.1, 3.62), (4, 2.1, 1.9, 0.7, 0.45))
			push!(r, seta(x - 0.14, y1, y2, P[j], corP, tom[j]), seta(x + 0.14, y1, y2, Q[j], corQ, tom[j]), nota(x, yn, "<b>$(nomes[j])</b>"; tam=13),
				nota(x - 0.27, (y1 + y2) / 2, "$(vg(abs(P[j]), 2))<br>kW"; cor=corP, ancora="right", tom=(tom[j] + 1) / 2),
				nota(x + 0.27, (y1 + y2) / 2, "$(vg(abs(Q[j]), 2))<br>kvar"; cor=corQ, ancora="left", tom=(tom[j] + 1) / 2))
		end
		return r
	end
	titulo(i) = "Etapa $(etapa[i])"
	c = cursor(1:9, 1; nome="Etapa", casas=0, metodo="update") do i
		[attr(y=[Ps(i), Qs(i)], text=[valores(Ps(i)), valores(Qs(i))]), Dict("annotations" => notas(i), "title.text" => titulo(i)), [0, 1]]
	end
	barramento = scatter(x=[0, 4.2], y=[2, 2], mode="lines", line=attr(color="black", width=5), hoverinfo="skip", showlegend=false, xaxis="x2", yaxis="y2")
	plot([barra(Ps(1), "P (kW)", corP, "kW"), barra(Qs(1), "Q (kvar)", corQ, "kvar"), barramento],
		moldura(altura=590, titulo=titulo(1), sliders=[c], barmode="group", annotations=notas(1), margin=attr(l=65, r=20, t=105, b=145),
			legend=attr(orientation="h", x=0.225, xanchor="center", y=1.06, yanchor="bottom"),
			xaxis=eixo("", [-0.5, 3.5]; domain=[0, 0.45]), yaxis=eixo("P (kW), Q (kvar)", [-3.2, 7.5]; zeroline=true, zerolinecolor="black", zerolinewidth=1),
			xaxis2=attr(range=[0, 4.2], domain=[0.53, 1], anchor="y2", visible=false), yaxis2=attr(range=[0.2, 3.95], anchor="x2", visible=false)))
end

# ╔═╡ 007d1792-2d79-5054-8910-dffc21cf09ba
begin
	# Dois alternadores em paralelo. f(P) e u(Q) devolvem as ordenadas em vazio (alt. 1, alt. 2) antes e depois, e a carga total
	function casa(a, b, X, s, xm, i, un)
		tr = GenericTrace[]
		for (o, nome, cor, traco) in ((a, "antes", "gray", "dash"), (b, "depois", "black", "solid"))
			y = (o[1] + o[2] - s * X) / 2
			x1, x2 = (o[1] - y) / s, (o[2] - y) / s
			comum = (; legendgroup=nome, xaxis=ref("x", i), yaxis=ref("y", i))
			push!(tr, scatter(; x=[0, xm], y=[o[1], o[1] - s * xm], mode="lines", line=attr(color=cores[1], dash=traco), showlegend=false, hoverinfo="skip", comum...))
			push!(tr, scatter(; x=[0, -xm], y=[o[2], o[2] - s * xm], mode="lines", line=attr(color=cores[2], dash=traco), showlegend=false, hoverinfo="skip", comum...))
			push!(tr, scatter(; x=[-x2, x1], y=[y, y], mode="lines+markers", name=nome, showlegend=(i == 1), line=attr(color=cor, dash=traco, width=1.3), marker=attr(color=cor, size=9),
				hovertext=["alternador 2: ", "alternador 1: "] .* [vg(x2, 2), vg(x1, 2)] .* " " .* un[1], hovertemplate="%{hovertext}<br>%{y:.2f} $(un[2])", comum...))
		end
		return tr
	end

	function paralelo(f, u, tf, tu; P0, Q0, Ps, Qs, nP, nQ, yf)
		pf(P) = casa(f(P)..., s_f, 6, 1, ("kW", "Hz"))
		pu(Q) = casa(u(Q)..., s_u, 4, 2, ("kvar", "V"))
		muda(tr, n, t, idx) = [attr(x=[c[:x] for c in tr], y=[c[:y] for c in tr], hovertext=[something(get(c.fields, :hovertext, nothing), "") for c in tr]), Dict("annotations[$n].text" => t), idx]
		c1 = cursor(P -> muda(pf(P), 0, tf(P), collect(0:5)), Ps, P0; nome=nP, un="kW", metodo="update", len=0.45)
		c2 = cursor(Q -> muda(pu(Q), 1, tu(Q), collect(6:11)), Qs, Q0; nome=nQ, un="kvar", metodo="update", x=0.55, len=0.45)
		ex(t, m, i, d) = eixo(t, [-m, m]; domain=d, anchor=ref("y", i), tickvals=collect(-m:m), ticktext=string.(abs.(-m:m)), zeroline=true, zerolinecolor="black", zerolinewidth=1)
		plot(vcat(pf(P0), pu(Q0)), moldura(altura=570, sliders=[c1, c2], margin=attr(l=65, r=20, t=90, b=145),
			xaxis=ex("P alt. 2  |  P alt. 1 (kW)", 6, 1, [0, 0.45]), xaxis2=ex("Q alt. 2  |  Q alt. 1 (kvar)", 4, 2, [0.55, 1]),
			yaxis=eixo("f (Hz)", yf), yaxis2=eixo("U (V)", [365, 425]; anchor="x2"),
			annotations=[titulo_painel(0.225, 1, tf(P0)), titulo_painel(0.775, 1, tu(Q0))]))
	end
end;

# ╔═╡ ac183084-0489-5d3f-bd0f-889c7f571d53
let
	f(P) = ((50, 50), (50 + s_f * P / 2, 50 + s_f * P / 2), P)
	u(Q) = ((400, 400), (400 + s_u * Q / 2, 400 + s_u * Q / 2), Q)
	tf(P) = "Ligação de $(vg(P, 1)) kW: sem regulação, f = $(vg(50 - s_f * P / 2, 2)) Hz"
	tu(Q) = "Ligação de $(vg(Q, 1)) kvar: sem regulação, U = $(vg(400 - s_u * Q / 2, 0)) V"
	paralelo(f, u, tf, tu; P0=5.8, Q0=2.9, Ps=0:0.2:7, Qs=0:0.1:4, nP="Carga activa ligada", nQ="Carga reactiva ligada", yf=[48, 51.5])
end

# ╔═╡ 1c2fe7d4-0a83-55db-a319-673eae090c91
let
	f(P) = ((50 + 1.5s_f, 50 + 4.3s_f), (50 + P * s_f, 50 + (5.8 - P) * s_f), 5.8)
	u(Q) = ((400, 400 + 2.9s_u), (400 + Q * s_u, 400 + (2.9 - Q) * s_u), 2.9)
	tf(P) = "Activa: $(vg(P, 1)) kW no alt. 1 e $(vg(5.8 - P, 1)) kW no alt. 2"
	tu(Q) = "Reactiva: $(vg(Q, 1)) kvar no alt. 1 e $(vg(2.9 - Q, 1)) kvar no alt. 2"
	paralelo(f, u, tf, tu; P0=2.9, Q0=1.0, Ps=0:0.1:5.8, Qs=0:0.1:2.9, nP="P final do alternador 1", nQ="Q final do alternador 1", yf=[48, 52])
end

# ╔═╡ 4f307958-54e1-5550-a0df-f471c7778c38
md"""
Nos três diagramas da $(ref_fig(:fig_vecv)) a extremidade de ``\overline{E}_0`` está à mesma altura, porque ``E_0\sin\delta`` é proporcional a ``P``. Do primeiro para o terceiro ``E_0`` aumenta, ``\delta`` diminui e a corrente roda de adiantada para atrasada. A corrente é a mesma no primeiro e no terceiro, mas não a margem de estabilidade: o ângulo de carga é $(vg(rad2deg(angle(fem(1.5, Q_ramo(1.5, 4, -1)))), 0))° no ponto subexcitado e $(vg(rad2deg(angle(fem(1.5, Q_ramo(1.5, 4, 1)))), 0))° no sobreexcitado.
"""

# ╔═╡ bb98bbad-47ad-52b4-85ec-3498da43ccfa
begin
	# Vectores E₀, U e jXₛI de um painel i (três séries), convenção de gerador
	function vectores(P, Q, i)
		E = fem(P, Q)
		v(a, b, nome, cor; kw...) = scatter(; x=[real(a), real(b)], y=[imag(a), imag(b)], mode="lines+markers", name=nome, legendgroup=nome, showlegend=(i == 1),
			line=attr(color=cor, width=2.5), marker=attr(color=cor, symbol="arrow", angleref="previous", size=[0, 13]), xaxis=ref("x", i), yaxis=ref("y", i),
			hovertemplate="extremidade: %{x:.0f} + j(%{y:.0f}) V", kw...)
		return [P == 0 ? v(0, E, "E₀", "green"; opacity=0.45, line=attr(color="green", width=8)) : v(0, E, "E₀", "green"), v(0, U_f, "U", "blue"), v(U_f, E, "jXₛI", "purple")]
	end

	# A corrente, multiplicada por K, é uma seta com legenda própria
	function seta_I(P, Q, i, K)
		I = K * corrente(P, Q)
		return attr(x=real(I), y=imag(I), ax=0, ay=0, xref=ref("x", i), yref=ref("y", i), axref=ref("x", i), ayref=ref("y", i), showarrow=true, arrowhead=2, arrowwidth=2.5, arrowcolor="red",
			text="", standoff=0)
	end
	legenda_I(K) = scatter(x=[NaN], y=[NaN], mode="lines", name="I (× $K)", line=attr(color="red", width=2.5), hoverinfo="skip")

	# Quatro diagramas com cursores para |P| e |Q|. casos: (título, sinal de P, sinal de Q).
	# P só altera as ordenadas de E₀ e a abcissa de I; Q só altera as abcissas de E₀ e a ordenada de I.
	function vectores_PQ(casos; K=30)
		tr = reduce(vcat, [vectores(p, q, i) for (i, (_, p, q)) in enumerate(casos)])
		dx, dy = ([0, 0.45], [0.55, 1]), ([0.6, 1], [0, 0.4])
		notas = vcat([titulo_painel(isodd(i) ? 0.225 : 0.775, i <= 2 ? 1 : 0.4, c[1]) for (i, c) in enumerate(casos)], [seta_I(p, q, i, K) for (i, (_, p, q)) in enumerate(casos)])
		idx = reduce(vcat, [[3i, 3i + 2] for i in 0:3])
		function muda(v, qual)
			dados, lay = [], Dict{String,Any}()
			for (i, (_, sp, sq)) in enumerate(casos)
				E, I = fem(sp * v, sq * v), K * corrente(sp * v, sq * v)
				append!(dados, qual == :P ? [[0, imag(E)], [0, imag(E)]] : [[0, real(E)], [U_f, real(E)]])
				lay["annotations[$(i+3)].$(qual == :P ? "x" : "y")"] = qual == :P ? real(I) : imag(I)
			end
			return [qual == :P ? attr(y=dados) : attr(x=dados), lay, idx]
		end
		vals = 0:0.1:2.5
		c1 = cursor(v -> muda(v, :P), vals, 1; nome="|P|", un="kW", metodo="update", len=0.45)
		c2 = cursor(v -> muda(v, :Q), vals, 1; nome="|Q|", un="kvar", metodo="update", x=0.55, len=0.45)
		ex(i) = eixo("Re (V)", [-120, 320]; domain=dx[isodd(i) ? 1 : 2], anchor=ref("y", i), constrain="domain")
		ey(i) = eixo("Im (V)", [-120, 120]; domain=dy[i <= 2 ? 1 : 2], anchor=ref("x", i), scaleanchor=ref("x", i), constrain="domain")
		plot(vcat(tr, legenda_I(K)), moldura(altura=760, sliders=[c1, c2], margin=attr(l=65, r=20, t=90, b=145), annotations=notas,
			xaxis=ex(1), xaxis2=ex(2), xaxis3=ex(3), xaxis4=ex(4), yaxis=ey(1), yaxis2=ey(2), yaxis3=ey(3), yaxis4=ey(4)))
	end
end;

# ╔═╡ 2f48ee02-7dd5-5e73-8636-78eb0ad55e53
vectores_PQ([("Ponto 8: alternador subexcitado", 1, -1), ("Ponto 5: alternador sobreexcitado", 1, 1),
	("Ponto 7: motor subexcitado", -1, -1), ("Ponto 6: motor sobreexcitado", -1, 1)])

# ╔═╡ dd33b6f9-1357-56e0-b317-f0b331c140be
vectores_PQ([("Ponto 4: alternador, cos φ = 1", 1, 0), ("Ponto 3: motor, cos φ = 1", -1, 0),
	("Ponto 2: compensador subexcitado", 0, -1), ("Ponto 1: compensador sobreexcitado", 0, 1)])

# ╔═╡ e7e74d52-164c-55af-b526-9932c0976c99
let
	K = 10
	Is = 3:8
	pos(I) = findfirst(==(I), I_m1s)
	reactivas(I) = (q = Q_ramo(1.5, I, 1); (-q, 0.0, q))
	titulos(I) = ("Subexcitado, $(ix_m1s[pos(I)]) mA", "Óptimo, $(ix_m1s[1]) mA", "Sobreexcitado, $(ix_m1e[pos(I)]) mA")
	com_δ(I) = [t * " (δ = $(vg(rad2deg(angle(fem(1.5, q))), 0))°)" for (t, q) in zip(titulos(I), reactivas(I))]
	dom = [[0.73, 1.0], [0.365, 0.635], [0.0, 0.27]]
	tr = reduce(vcat, [vectores(1.5, q, i) for (i, q) in enumerate(reactivas(4))])
	notas = vcat([titulo_painel(0.5, dom[i][2], com_δ(4)[i]) for i in 1:3], [seta_I(1.5, q, i, K) for (i, q) in enumerate(reactivas(4))])
	c = cursor(Is, 4; nome="Corrente nos pontos sub e sobreexcitado", un="A", casas=0, metodo="update") do I
		Es = [fem(1.5, q) for q in reactivas(I)]
		lay = Dict{String,Any}()
		for i in 1:3
			lay["annotations[$(i-1)].text"] = com_δ(I)[i]
			lay["annotations[$(i+2)].x"] = K * real(corrente(1.5, reactivas(I)[i]))
			lay["annotations[$(i+2)].y"] = K * imag(corrente(1.5, reactivas(I)[i]))
		end
		[attr(x=reduce(vcat, [[[0, real(E)], [U_f, real(E)]] for E in Es]), y=reduce(vcat, [[[0, imag(E)], [0, imag(E)]] for E in Es])), lay, reduce(vcat, [[3i, 3i + 2] for i in 0:2])]
	end
	ex(i) = eixo("Re (V)", [-20, 410]; anchor=ref("y", i), constrain="domain")
	ey(i) = eixo("Im (V)", [-82, 82]; domain=dom[i], anchor=ref("x", i), scaleanchor=ref("x", i), constrain="domain")
	plot(vcat(tr, legenda_I(K)), moldura(altura=1000, sliders=[c], annotations=notas, xaxis=ex(1), xaxis2=ex(2), xaxis3=ex(3), yaxis=ey(1), yaxis2=ey(2), yaxis3=ey(3)))
end

# ╔═╡ f3f6d668-ef7b-5557-83ac-45d09264364d
begin
	version=VERSION
	md"""
	*Notebook* desenvolvido em `Julia` versão $(version).
	"""
end

# ╔═╡ 86dee2e5-6113-548d-a5b8-f9827cb6d033
TableOfContents(title="Índice", depth=4)

# ╔═╡ 69c27af5-665e-58b7-bdf7-0e789f89a79c
md"""
|  |  |
|:--:|:--|
|  | Relatório do Grupo 3 no formato dos *notebooks* da colecção "[_Notebooks_ Computacionais Aplicados a Máquinas Elétricas II](https://ricardo-luis.github.io/me-2/)" de Ricardo Luís. |
| **Terms of Use** | All narrative and visual content is shared under the Creative Commons Attribution-ShareAlike 4.0 International License ([CC BY-SA 4.0](http://creativecommons.org/licenses/by-sa/4.0/)), while the Julia code snippets are released under the [MIT License](https://www.tldrlegal.com/license/mit-license).|
|  | Notebooks de referência: $©$ 2022-2026 [Ricardo Luís](https://ricardo-luis.github.io). Relatório: Grupo 3, 2026. |
"""

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Base64 = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
PlutoPlotly = "8e989ff0-3d88-8e9f-f020-2b208a939ff0"
PlutoTeachingTools = "661c6b06-c737-4d37-b85c-46df65de6f69"
PlutoUI = "7f904dfe-b85e-4ff6-b463-dae2292396a8"

[compat]
PlutoPlotly = "~0.6.6"
PlutoTeachingTools = "~0.4.7"
PlutoUI = "~0.7.83"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.4"
manifest_format = "2.1"
project_hash = "1d71c2840ede6062a2533044c7fd97289db21606"

[[deps.AbstractPlutoDingetjes]]
git-tree-sha1 = "e71ee7b4aa06b045259a7d6101e1cb45ad140bce"
registries = "General"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.4.1"

[[deps.ArgTools]]
uuid = "0dad84c5-d112-42e6-8d28-ef12dabb789f"
version = "1.1.2"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.ColorSchemes]]
deps = ["ColorTypes", "ColorVectorSpace", "Colors", "FixedPointNumbers", "PrecompileTools", "Random"]
git-tree-sha1 = "060adaf7a5c2e14bca025edf0eea0206ffdebd87"
registries = "General"
uuid = "35d6a980-a343-548e-a6ea-1d62b119f2f4"
version = "3.32.0"

[[deps.ColorTypes]]
deps = ["FixedPointNumbers", "Random"]
git-tree-sha1 = "328c4f9901e3459ccab4065b0037448ff154ef5b"
registries = "General"
uuid = "3da002f7-5984-5a60-b8a6-cbb66c0b333f"
version = "0.12.6"
weakdeps = ["StyledStrings"]

    [deps.ColorTypes.extensions]
    StyledStringsExt = "StyledStrings"

[[deps.ColorVectorSpace]]
deps = ["ColorTypes", "FixedPointNumbers", "LinearAlgebra", "Requires", "Statistics", "TensorCore"]
git-tree-sha1 = "1b26bfe1e23b0fbf350ef5e37a8608caeeafd9de"
registries = "General"
uuid = "c3611d14-8923-5661-9e6a-0046d554d3a4"
version = "0.11.3"

    [deps.ColorVectorSpace.extensions]
    SpecialFunctionsExt = "SpecialFunctions"

    [deps.ColorVectorSpace.weakdeps]
    SpecialFunctions = "276daf66-3868-5448-9aa4-cd146d93841b"

[[deps.Colors]]
deps = ["ColorTypes", "FixedPointNumbers", "LinearAlgebra", "Reexport"]
git-tree-sha1 = "0903cd92ebbdfb16cc69f8722bdc77012fe159c7"
registries = "General"
uuid = "5ae59095-9a9b-59fe-a467-6f913c188581"
version = "0.13.5"

[[deps.CompilerSupportLibraries_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "e66e0078-7015-5450-92f7-15fbd957f2ae"
version = "1.5.5+2"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.DelimitedFiles]]
deps = ["Mmap"]
git-tree-sha1 = "9e2f36d3c96a820c678f2f1f1782582fcf685bae"
registries = "General"
uuid = "8bb1440f-4735-579b-a4ab-409b98df4dab"
version = "1.9.1"

[[deps.DocStringExtensions]]
git-tree-sha1 = "7442a5dfe1ebb773c29cc2962a8980f47221d76c"
registries = "General"
uuid = "ffbed154-4ef7-542d-bbb7-c09d3a79fcae"
version = "0.9.5"

[[deps.Downloads]]
deps = ["ArgTools", "FileWatching", "LibCURL", "NetworkOptions"]
uuid = "f43a241f-c20a-4ad4-852c-f6b1247861c6"
version = "1.7.0"

[[deps.FileWatching]]
uuid = "7b1f6079-737a-58dc-b8bc-7a2ca5c1b5ee"
version = "1.11.0"

[[deps.FixedPointNumbers]]
deps = ["Random", "Statistics"]
git-tree-sha1 = "59af96b98217c6ef4ae0dfe065ac7c20831d1a84"
registries = "General"
uuid = "53c48c17-4a7d-5ca2-90c5-79b7896eea93"
version = "0.8.6"

[[deps.Format]]
git-tree-sha1 = "9c68794ef81b08086aeb32eeaf33531668d5f5fc"
registries = "General"
uuid = "1fa38f19-a742-5d3f-a2b9-30dd87b9d5f8"
version = "1.3.7"

[[deps.Ghostscript_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Zlib_jll"]
git-tree-sha1 = "73190d819f1186be47cf524e91799468d2c24fa1"
registries = "General"
uuid = "61579ee1-b43e-5ca0-a5da-69d92c66a64b"
version = "10.8.0+0"

[[deps.HashArrayMappedTries]]
git-tree-sha1 = "2eaa69a7cab70a52b9687c8bf950a5a93ec895ae"
registries = "General"
uuid = "076d061b-32b6-4027-95e0-9a2c6f6d7e74"
version = "0.2.0"

[[deps.Hyperscript]]
deps = ["Test"]
git-tree-sha1 = "179267cfa5e712760cd43dcae385d7ea90cc25a4"
registries = "General"
uuid = "47d2ed2b-36de-50cf-bf87-49c2cf4b8b91"
version = "0.0.5"

[[deps.HypertextLiteral]]
deps = ["Tricks"]
git-tree-sha1 = "d1a86724f81bcd184a38fd284ce183ec067d71a0"
registries = "General"
uuid = "ac1192a8-f4b3-4bfe-ba22-af5b92cd3ab2"
version = "1.0.0"

[[deps.IOCapture]]
deps = ["Logging", "Random"]
git-tree-sha1 = "0ee181ec08df7d7c911901ea38baf16f755114dc"
registries = "General"
uuid = "b5f81e59-6552-4d32-b1f0-c071b021bf89"
version = "1.0.0"

[[deps.InteractiveUtils]]
deps = ["Markdown"]
uuid = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
version = "1.11.0"

[[deps.JLLWrappers]]
deps = ["Artifacts", "Preferences"]
git-tree-sha1 = "7204148362dafe5fe6a273f855b8ccbe4df8173e"
registries = "General"
uuid = "692b3bcd-3c85-4b1f-b108-f13ce0eb3210"
version = "1.8.0"

[[deps.JSON]]
deps = ["Dates", "Logging", "Parsers", "PrecompileTools", "StructUtils", "UUIDs", "Unicode"]
git-tree-sha1 = "20bd8fbd8f6c9ec2e6d7e6f5ce31230016d7582c"
registries = "General"
uuid = "682c06a0-de6a-54ab-a142-c8b1cf79cde6"
version = "1.15.0"

    [deps.JSON.extensions]
    JSONArrowExt = ["ArrowTypes"]
    JSONSerializationExt = ["Serialization"]

    [deps.JSON.weakdeps]
    ArrowTypes = "31f734f8-188a-4ce0-8406-c8a06bd891cd"
    Serialization = "9e88b42a-f829-5b0c-bbe9-9e923198166b"

[[deps.JuliaSyntaxHighlighting]]
deps = ["StyledStrings"]
uuid = "ac6e5ff7-fb65-4e79-a425-ec3bc9c03011"
version = "1.12.0"

[[deps.LaTeXStrings]]
git-tree-sha1 = "f88f3ccef05a6a72a0cf0ed417c8fd68530f4ab2"
registries = "General"
uuid = "b964fa9f-0449-5b57-a5c2-d3ea65f4040f"
version = "1.4.1"

[[deps.Latexify]]
deps = ["Format", "Ghostscript_jll", "InteractiveUtils", "LaTeXStrings", "MacroTools", "Markdown", "OrderedCollections", "Requires"]
git-tree-sha1 = "c4a2d15187970812e9fa58e7128a6a1f2d86b26c"
registries = "General"
uuid = "23fbe1c1-3f47-55db-b15f-69d7ec21a316"
version = "0.16.18"

    [deps.Latexify.extensions]
    DataFramesExt = "DataFrames"
    SparseArraysExt = "SparseArrays"
    SymEngineExt = "SymEngine"
    TectonicExt = "tectonic_jll"

    [deps.Latexify.weakdeps]
    DataFrames = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    SymEngine = "123dc426-2d89-5057-bbad-38513e3affd8"
    tectonic_jll = "d7dd28d6-a5e6-559c-9131-7eb760cdacc5"

[[deps.LibCURL]]
deps = ["LibCURL_jll", "MozillaCACerts_jll"]
uuid = "b27032c2-a3e7-50c8-80cd-2d36dbcbfd21"
version = "1.0.0"

[[deps.LibCURL_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "Zlib_jll", "Zstd_jll", "nghttp2_jll"]
uuid = "deac9b47-8bc7-5906-a0fe-35ac56dc84c0"
version = "8.22.0+0"

[[deps.LibGit2]]
deps = ["LibGit2_jll", "NetworkOptions", "Printf", "SHA"]
uuid = "76f85450-5226-5b5a-8eaa-529ad045b433"
version = "1.11.0"

[[deps.LibGit2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "PCRE2_jll", "Zlib_jll"]
uuid = "e37daf67-58a4-590a-8e99-b0245dd2ffc5"
version = "1.9.7+0"

[[deps.LibSSH2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl", "OpenSSL_jll", "Zlib_jll"]
uuid = "29816b5a-b9ab-546f-933c-edad1886dfa8"
version = "1.11.104+0"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

[[deps.Logging]]
uuid = "56ddb016-857b-54e1-b83d-db4d58db5568"
version = "1.11.0"

[[deps.MIMEs]]
git-tree-sha1 = "c64d943587f7187e751162b3b84445bbbd79f691"
registries = "General"
uuid = "6c6e2e6c-3030-632d-7369-2d6c69616d65"
version = "1.1.0"

[[deps.MacroTools]]
git-tree-sha1 = "8411b920f59d8c0e5bab56748e0619275dc13bbb"
registries = "General"
uuid = "1914dd2f-81c6-5fcd-8719-6d5c9610ff09"
version = "0.5.17"

[[deps.Markdown]]
deps = ["Base64", "JuliaSyntaxHighlighting", "StyledStrings"]
uuid = "d6f4376e-aef5-505a-96c1-9c027394607a"
version = "1.11.0"

[[deps.Mmap]]
uuid = "a63ad114-7e13-5084-954f-fe012c677804"
version = "1.11.0"

[[deps.MozillaCACerts_jll]]
uuid = "14a3606d-f60d-562e-9121-12d972cd8159"
version = "2026.11.5"

[[deps.NetworkOptions]]
uuid = "ca575930-c2e3-43a9-ace4-1e988b2c1908"
version = "1.3.0"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.30+1"

[[deps.OpenSSL_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "458c3c95-2e84-50aa-8efc-19380b2a3a95"
version = "3.5.8+0"

[[deps.OrderedCollections]]
git-tree-sha1 = "94ba93778373a53bfd5a0caaf7d809c445292ff4"
registries = "General"
uuid = "bac558e1-5e72-5ebc-8fee-abe8a469f55d"
version = "1.8.2"

[[deps.PCRE2_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "efcefdf7-47ab-520b-bdef-62a2eaa19f15"
version = "10.47.0+0"

[[deps.Parameters]]
deps = ["OrderedCollections", "UnPack"]
git-tree-sha1 = "34c0e9ad262e5f7fc75b10a9952ca7692cfc5fbe"
registries = "General"
uuid = "d96e819e-fc66-5662-9728-84c9c7592b0a"
version = "0.12.3"

[[deps.Parsers]]
deps = ["Dates", "PrecompileTools"]
git-tree-sha1 = "e5ae52d1f4f19a9591d615cb0f1ef8d415b40933"
registries = "General"
uuid = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"
version = "3.0.6"

[[deps.Pkg]]
deps = ["Artifacts", "Dates", "Downloads", "FileWatching", "LibGit2", "Libdl", "Logging", "Markdown", "Printf", "Random", "SHA", "TOML", "Tar", "UUIDs", "Zstd_jll", "p7zip_jll"]
uuid = "44cfe95a-1eb2-52ea-b672-e2afdf69b78f"
version = "1.13.0"
weakdeps = ["REPL"]

    [deps.Pkg.extensions]
    REPLExt = "REPL"

[[deps.PlotlyBase]]
deps = ["ColorSchemes", "Colors", "Dates", "DelimitedFiles", "DocStringExtensions", "JSON", "LaTeXStrings", "Logging", "Parameters", "Pkg", "REPL", "Requires", "Statistics", "UUIDs"]
git-tree-sha1 = "6256ab3ee24ef079b3afa310593817e069925eeb"
registries = "General"
uuid = "a03496cd-edff-5a9b-9e67-9cda94a718b5"
version = "0.8.23"

    [deps.PlotlyBase.extensions]
    DataFramesExt = "DataFrames"
    DistributionsExt = "Distributions"
    IJuliaExt = "IJulia"
    JSON3Ext = "JSON3"

    [deps.PlotlyBase.weakdeps]
    DataFrames = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
    Distributions = "31c24e10-a181-5473-b8eb-7969acd0382f"
    IJulia = "7073ff75-c697-5162-941a-fcdaad2a7d2a"
    JSON3 = "0f8b85d8-7281-11e9-16c2-39a750bddbf1"

[[deps.PlutoPlotly]]
deps = ["AbstractPlutoDingetjes", "Artifacts", "ColorSchemes", "Colors", "Dates", "Downloads", "HypertextLiteral", "InteractiveUtils", "LaTeXStrings", "Markdown", "Pkg", "PlotlyBase", "PrecompileTools", "Reexport", "ScopedValues", "Scratch", "TOML"]
git-tree-sha1 = "2b9e3d771adfe535a4fdda855f4741fdaacd3f7f"
registries = "General"
uuid = "8e989ff0-3d88-8e9f-f020-2b208a939ff0"
version = "0.6.6"

    [deps.PlutoPlotly.extensions]
    PlotlyKaleidoExt = "PlotlyKaleido"
    UnitfulExt = "Unitful"

    [deps.PlutoPlotly.weakdeps]
    PlotlyKaleido = "f2990250-8cf9-495f-b13a-cce12b45703c"
    Unitful = "1986cc42-f94f-5a68-af5c-568840ba703d"

[[deps.PlutoTeachingTools]]
deps = ["Downloads", "HypertextLiteral", "Latexify", "Markdown", "PlutoUI"]
git-tree-sha1 = "90b41ced6bacd8c01bd05da8aed35c5458891749"
registries = "General"
uuid = "661c6b06-c737-4d37-b85c-46df65de6f69"
version = "0.4.7"

[[deps.PlutoUI]]
deps = ["AbstractPlutoDingetjes", "Base64", "ColorTypes", "Dates", "Downloads", "FixedPointNumbers", "Hyperscript", "HypertextLiteral", "IOCapture", "InteractiveUtils", "Logging", "MIMEs", "Markdown", "Random", "Reexport", "URIs", "UUIDs"]
git-tree-sha1 = "e189d0623e7ce9c37389bac17e80aac3b0302e75"
registries = "General"
uuid = "7f904dfe-b85e-4ff6-b463-dae2292396a8"
version = "0.7.83"

[[deps.PrecompileTools]]
deps = ["Preferences"]
git-tree-sha1 = "1e697ad6f68af89cd3651bbe9b4a7b5d800adf5a"
registries = "General"
uuid = "aea7be01-6a6a-4083-8856-8a6e6704d82a"
version = "1.4.0"

[[deps.Preferences]]
deps = ["TOML"]
git-tree-sha1 = "aef1987d90dcc2e2cbd919ad10b2d25bcce4f418"
registries = "General"
uuid = "21216c6a-2e73-6563-6e65-726566657250"
version = "1.6.1"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.REPL]]
deps = ["Base64", "Dates", "FileWatching", "InteractiveUtils", "JuliaSyntaxHighlighting", "Markdown", "Sockets", "StyledStrings", "Unicode"]
uuid = "3fa0cd96-eef1-5676-8a61-b3b8758bbffb"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.Reexport]]
git-tree-sha1 = "45e428421666073eab6f2da5c9d310d99bb12f9b"
registries = "General"
uuid = "189a3867-3050-52da-a836-e630ba90ab69"
version = "1.2.2"

[[deps.Requires]]
deps = ["UUIDs"]
git-tree-sha1 = "62389eeff14780bfe55195b7204c0d8738436d64"
registries = "General"
uuid = "ae029012-a4dd-5104-9daa-d747884805df"
version = "1.3.1"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "1.0.0"

[[deps.ScopedValues]]
deps = ["HashArrayMappedTries", "Logging"]
git-tree-sha1 = "67a144433c4ce877ee6d1ada69a124d6b1ecf7be"
registries = "General"
uuid = "7e506255-f358-4e82-b7e4-beb19740aa63"
version = "1.6.2"

[[deps.Scratch]]
deps = ["Dates"]
git-tree-sha1 = "9b81b8393e50b7d4e6d0a9f14e192294d3b7c109"
registries = "General"
uuid = "6c6a2e73-6563-6170-7368-637461726353"
version = "1.3.0"

[[deps.Serialization]]
uuid = "9e88b42a-f829-5b0c-bbe9-9e923198166b"
version = "1.11.0"

[[deps.Sockets]]
uuid = "6462fe0b-24de-5631-8697-dd941f90decc"
version = "1.11.0"

[[deps.Statistics]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "e2b53ce13a53367e96601081e33d34746b571bad"
registries = "General"
uuid = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"
version = "1.11.5"

    [deps.Statistics.extensions]
    SparseArraysExt = ["SparseArrays"]

    [deps.Statistics.weakdeps]
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"

[[deps.StructUtils]]
deps = ["Dates", "UUIDs"]
git-tree-sha1 = "e55e357772dd3b17e104c5a121e525c6f2173586"
registries = "General"
uuid = "ec057cc2-7a8d-4b58-b3b3-92acb9f63b42"
version = "2.13.1"

    [deps.StructUtils.extensions]
    StructUtilsDBInterfaceExt = ["DBInterface", "Tables"]
    StructUtilsDataFramesExt = ["DataFrames"]
    StructUtilsLazilyInitializedFieldsExt = ["LazilyInitializedFields"]
    StructUtilsMeasurementsExt = ["Measurements"]
    StructUtilsStaticArraysCoreExt = ["StaticArraysCore"]
    StructUtilsTablesExt = ["Tables"]

    [deps.StructUtils.weakdeps]
    DBInterface = "a10d1c49-ce27-4219-8d33-6db1a4562965"
    DataFrames = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
    LazilyInitializedFields = "0e77f7df-68c5-4e49-93ce-4cd80f5598bf"
    Measurements = "eff96d63-e80a-5855-80a2-b1b0885c5ab7"
    StaticArraysCore = "1e83bf80-4336-4d27-bf5d-d5a4f845583c"
    Tables = "bd369af6-aec1-5ad0-b16a-f7cc5008161c"

[[deps.StyledStrings]]
uuid = "f489334b-da3d-4c2e-b8f0-e476e12c162b"
version = "1.11.0"

[[deps.TOML]]
deps = ["Dates"]
uuid = "fa267f1f-6049-4f14-aa54-33bafae1ed76"
version = "1.0.3"

[[deps.Tar]]
deps = ["ArgTools", "SHA"]
uuid = "a4e569a6-e804-4fa4-b0f3-eef7a1d5b13e"
version = "1.10.0"

[[deps.TensorCore]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "1feb45f88d133a655e001435632f019a9a1bcdb6"
registries = "General"
uuid = "62fd8b95-f654-4bbd-a8a5-9c27f68ccd50"
version = "0.1.1"

[[deps.Test]]
deps = ["InteractiveUtils", "Logging", "Random", "Serialization"]
uuid = "8dfed614-e22c-5e08-85e1-65c5234f0b40"
version = "1.11.0"

[[deps.Tricks]]
git-tree-sha1 = "311349fd1c93a31f783f977a71e8b062a57d4101"
registries = "General"
uuid = "410a4b4d-49e4-4fbc-ab6d-cb71b17b3775"
version = "0.1.13"

[[deps.URIs]]
deps = ["Serialization"]
git-tree-sha1 = "0a90f22045ab5e6a76b04698c74588ccd96de0a8"
registries = "General"
uuid = "5c2747f8-b7ea-4ff2-ba2e-563bfd36b1d4"
version = "1.8.1"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.UnPack]]
git-tree-sha1 = "387c1f73762231e86e0c9c5443ce3b4a0a9a0c2b"
registries = "General"
uuid = "3a884ed6-31ef-47d7-9d2a-63182c4928ed"
version = "1.0.2"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.Zlib_jll]]
deps = ["Libdl"]
uuid = "83775a58-1f1d-513f-b197-d71354ab007a"
version = "1.3.2+0"

[[deps.Zstd_jll]]
deps = ["CompilerSupportLibraries_jll", "Libdl"]
uuid = "3161d3a3-bdf6-5164-811a-617609db77b4"
version = "1.5.7+1"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[[deps.nghttp2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "8e850ede-7688-5339-a07c-302acd2aaf8d"
version = "1.70.0+0"

[[deps.p7zip_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "3f19e933-33d8-53b3-aaab-bd5110c3b7a0"
version = "17.8.5+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╟─0b9955d8-b8b7-5c72-968e-4c9b99a58921
# ╟─ce436b55-24ec-5e9a-923b-5b4eb74d0b24
# ╟─27a65bc9-e103-54b9-90aa-b8b0c492a64c
# ╟─6c25d464-dfa1-54d2-84ad-acec0fe2ca36
# ╟─eed4d837-9e0d-5637-858e-d38519cc7b61
# ╟─0eb13b30-79c4-5cd4-9b6e-e808a5d29b51
# ╟─002e1044-9f21-5414-8c78-d39e6eaa79f3
# ╟─fc0bcda3-2449-5248-8fb8-dd0f6a9efbc3
# ╟─1e360611-b6f6-516e-a2cf-a86d9b3f4a91
# ╟─829ae9c3-758e-53b1-8651-a27b4b0c9bfd
# ╟─a60d0f17-cf14-5e1d-b696-479c0302fd32
# ╟─d4188e08-51b6-5534-a50e-b3aa33277e62
# ╟─d9d51799-68f3-5072-a59c-becf977a681d
# ╟─4008290a-96e6-5406-affe-ecf7309f5d82
# ╟─70991e8b-07be-53d3-a3ec-0767a6fea218
# ╟─0ccdaf7e-c1af-5193-abac-94ac3d2e642a
# ╟─6059b532-d412-5cb7-b8fa-f8ccc871f9fa
# ╟─7c953ce7-2e84-5bfe-877b-0737bb6ef0cc
# ╟─6db084a8-a80d-5195-9676-66a692b30ff7
# ╟─3a27fc72-0545-53e1-9d50-2e28b8992c5d
# ╟─038afefc-ca05-57c3-b1c8-a9fa8c797c2c
# ╟─b1f6a699-3391-5c82-a555-3792c9e88d6f
# ╟─1223f601-25cf-5bce-aea5-00c2bd21554c
# ╟─2531324a-36d6-5317-852a-9d3f8b808e92
# ╟─19577432-c856-5167-9c99-72673a961979
# ╟─e48f383c-434a-5ebb-89cf-7cffca4d5314
# ╟─a036b012-e503-5776-bb4b-b3519cdee168
# ╟─29c30120-ace5-5988-b0d4-e8cd1f15c27c
# ╟─d003b344-4b29-58cd-97d0-79f7379daf54
# ╟─9d2f250b-287b-5c56-854c-faa911bd2db9
# ╟─09cb3d3b-d748-5a48-8b5c-976522804671
# ╟─d9a3cf9c-f713-59e5-92c1-0661d07766c6
# ╟─049fdeb7-0903-577e-8065-738ad9898380
# ╟─a6645ab3-41cd-5859-b721-009afd1e6a80
# ╟─92fb3382-233a-5e6c-af87-c17fe638def6
# ╟─46aa59a8-d600-5025-9667-3790696e7e53
# ╟─59f37855-0c57-5d7e-a175-1b7a05f8ce37
# ╟─17259ab7-5a81-5a14-a374-60974de859a1
# ╟─71e75e9b-cda3-5828-94f4-ddb85d5049e3
# ╟─c0b02edd-b493-5064-be8e-1baf8ecc64de
# ╟─8a772397-afa5-582c-84f8-4e15241f4333
# ╟─6b0518bd-e102-5f35-9579-71e380ece477
# ╟─f05da643-e79c-5a94-bcca-d2838f9617ce
# ╟─0d50cdac-0efc-5a48-9e82-67129ca3702a
# ╟─3f681c15-504a-5467-b814-e065844bea5f
# ╟─3efe78b7-a553-5c26-b0d3-f7409bfe810f
# ╟─54de772f-5081-5a85-81db-962c33680885
# ╟─c29377c2-576d-54ac-8c3f-fcf81357cd29
# ╟─9946a265-91d7-5008-a0a8-dc2249a1820d
# ╟─e9ebac7b-e64f-5245-b0b8-1d5f22962413
# ╟─46e89530-cceb-5884-b155-2fc82bc837ff
# ╟─11a05060-b746-592a-bbb7-cc4cbce38b64
# ╟─76f4c86f-68dd-581a-8aa4-79c3963a3cbd
# ╟─fb99b647-b974-5d59-b0de-72414a6dd396
# ╟─ec18cb40-7995-533b-b407-32c81e3ed672
# ╟─eea0200a-225f-5f61-a826-cbcf162496d7
# ╟─0e715864-100f-5a47-ae87-42d52b0e2aed
# ╟─656465d5-8124-5c20-9745-26b03d1e9ea3
# ╟─697a9395-80c6-5541-9bef-2b0c4b5ec86e
# ╟─afad9be9-8d46-5c8c-9595-f4cba61e3721
# ╟─94f12a78-ac82-5711-8218-c53715c7b251
# ╟─9abd3464-d95f-5613-b0b5-87d1c5b6b4d4
# ╟─5e93e7bb-1f45-585d-adfc-786783c36898
# ╟─f6fc0a40-d362-52a1-ba69-885c2a23a453
# ╟─2f48ee02-7dd5-5e73-8636-78eb0ad55e53
# ╟─f346d016-0cd1-57a6-8ff1-6de423fba610
# ╟─dd33b6f9-1357-56e0-b317-f0b331c140be
# ╟─4f33c3b2-f236-530c-8d67-242388049622
# ╟─851b5df4-ade8-5019-b87e-af7b588a8172
# ╟─b0f4f4cf-50ff-5332-b744-16a1daa585bc
# ╟─f17d9f83-94f3-5ad3-84f4-c23022490106
# ╟─9f832c84-e7d8-5928-94ed-0c693ee0c765
# ╟─e008e960-d00e-5688-8e85-716d93d4d0a5
# ╟─d463a45e-9286-51df-bcce-33ac86d63a46
# ╟─849ed166-1ed3-5a81-9253-248c75a06da9
# ╟─70e39bf6-6899-55ff-bee0-35faa8407da1
# ╟─3ad6279e-3a5b-5e7d-a2d5-d2aaf92d1518
# ╟─d268b767-84f1-597a-8ca0-23dbfc9ec029
# ╟─bf7abfc7-13c1-5cc2-8965-0a125108477d
# ╟─97e0d163-3deb-5533-b311-a46da9ba1c14
# ╟─d044bf67-b9be-523c-a3f0-c204d4040eb5
# ╟─a57c6b7f-82d6-5cf8-9357-7f8f42c1f11b
# ╟─75d665c0-65cd-5092-adba-40f3b27b44e8
# ╟─28453912-a502-5919-b387-0df20bbd3843
# ╟─8e758af2-cda5-50ed-a2da-40167d1fd444
# ╟─abedbe98-4d20-551f-bb4e-d950a623c536
# ╟─d0d22447-e4c6-5246-bc1a-263b00c2da6d
# ╟─d8f785ad-433a-5a24-adb9-78d24f72a38b
# ╟─4d1a65f0-6e90-5e33-8c47-c58db1cc6e24
# ╟─f1eff95d-51a3-5647-80d6-18f104317b48
# ╟─5b3045f9-7d21-56da-8aec-c1ccf0e5f511
# ╟─94cd83cd-0412-5c64-a46a-cb8d108e8805
# ╟─8a8ed6da-4365-534c-8bf7-671fd87d74ea
# ╟─76443dfa-45ca-5bb8-bb34-d4fc7c26118c
# ╟─e3c944e2-1a52-5a6b-918d-e770a4f91960
# ╟─43219c17-798f-5b9d-b44d-4839af88ff2d
# ╟─85a261a3-b25d-5e9e-8145-ca16e722f275
# ╟─1b28e192-4b6c-5427-b35f-f3883ed6b279
# ╟─8fd95037-fa2e-5a8d-8c15-0a294f3b2402
# ╟─7d65585c-0aaf-5baa-9abb-42d8d102c849
# ╟─e7e74d52-164c-55af-b526-9932c0976c99
# ╟─9c419827-dbc1-520e-a383-379bc4ba5746
# ╟─4f307958-54e1-5550-a0df-f471c7778c38
# ╟─7f0c1f72-e8ac-5076-9de6-14fb048cae34
# ╟─b5764984-fafa-5bac-bbe1-db184bfe3bf2
# ╟─d98acb90-41c0-57f5-afca-ae2b8dd28731
# ╟─ac1c163d-fa80-5931-8318-7352607aaa06
# ╟─1799becf-84b8-5e7f-990c-c3c7397fa597
# ╟─c2120411-9a41-5524-bd43-e2674cc32c02
# ╟─d2f8931d-8521-5d75-b9a3-ba2589326359
# ╟─3c1f5419-ce3b-5b42-9db7-51eebf4fc143
# ╟─f0c5a8cc-b3a3-542a-9b53-92371b16fb0f
# ╟─236aa4a8-bb05-5d5f-a36c-d0d18b99510d
# ╟─9011898f-0f97-587c-a376-197939ece3e0
# ╟─6cd71888-12e4-54b7-8652-574a2d1d1cb1
# ╟─ac183084-0489-5d3f-bd0f-889c7f571d53
# ╟─0b515008-e01b-5f38-8d15-cc10a92876c9
# ╟─8270b37f-f369-5a38-847e-52b2b7224aaa
# ╟─7194f3fc-3047-502b-9435-61470d47a81f
# ╟─1c2fe7d4-0a83-55db-a319-673eae090c91
# ╟─7735b27f-8e0b-52d7-9021-44a6ad2d3a4b
# ╟─ba2b334a-ffbc-57ae-be20-d84bc53078fc
# ╟─d398f334-3b15-5ad2-a765-8434fb41513c
# ╟─df41d1eb-8b96-5b57-be18-211fe5bb0ec4
# ╟─4d3436a1-81c6-5041-a39c-0e66a2b8a31a
# ╟─b1766e52-32d0-55e9-827e-efa1794683cb
# ╟─d58a10fe-f306-58fb-94d0-b84ce97b1fc8
# ╟─ead1815e-b00a-5946-93fd-8ddca128c31b
# ╟─09e33c89-b995-51e4-a54a-e027ce4865e8
# ╟─375e1fc0-0c3f-510f-82c1-972b8ae6a20e
# ╟─64a7d791-5be6-54fe-bc69-a877c004b584
# ╟─4d9c8bb0-8200-5b31-be63-9da7a4f51ab2
# ╟─9025b7d8-e7cf-58fe-bc55-da78ccf6f915
# ╟─0f0f9b75-7d95-5799-be46-90220ee834c1
# ╟─f0c11e0c-b218-5af3-9388-08d8632f9537
# ╟─06e98509-07ed-51c8-baab-588e3cd17508
# ╟─97a94766-016b-52df-95ee-85a7b7466da5
# ╟─2325514c-fd64-5b0a-9bcf-db2007c94082
# ╟─2fdde39f-94d4-5dce-9108-8b8b83485805
# ╟─bb98bbad-47ad-52b4-85ec-3498da43ccfa
# ╟─007d1792-2d79-5054-8910-dffc21cf09ba
# ╟─502cff79-e3ea-5e47-bd59-37666daa111e
# ╟─f3f6d668-ef7b-5557-83ac-45d09264364d
# ╟─86dee2e5-6113-548d-a5b8-f9827cb6d033
# ╟─69c27af5-665e-58b7-bdf7-0e789f89a79c
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
