### A Pluto.jl notebook ###
# v1.0.3

#> [frontmatter]
#> tags = ["lab-report", "module5"]
#> title = "📄 TL5: Transitórios de Máquinas Eléctricas"
#> layout = "layout.jlhtml"

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end


# ╔═╡ 03d72091-391f-4858-b7f8-969e47288be9
using PlutoUI, PlutoTeachingTools, CSV , DataFrames, HTTP, Plots, EasyFit
#=
Short packages description:
 - PlutoUI.jl, to add interactivity objects to notebook
 - PlutoTeachingTools.jl, to enhance the notebook
 - CSV.jl, a CSV (Comma Separated Values) file reading and writing
 - DataFrames.jl, Data manipulation and analysis with tabular structures
 - HTTP.jl, HTTP client and server functionality for web request
 - Plots.jl, visualization interface and toolset to build graphics
 - EasyFit.jl, interface for obtaining fits of 2D data
=#

# ╔═╡ 2c8630b8-91e2-4563-814d-7d310cffb4ef
TwoColumnWideLeft(logo_adaptativo(my_logos, my_links, default_logo="isel"),
md"""
$$\begin{align}
\\[-5mm]
\small{\textsf{Licenciatura em Engenharia Electrotécnica}} \\
\href{https://www.isel.pt/sites/default/files/FUC_202425_3894.pdf}{\textcolor{Bittersweet}{\small{\textbf{Máquinas Eléctricas II}}}} \\
\small{\texttt{Última actualização: 11·12·2026}}
\end{align}$$
"""
)

# ╔═╡ 5828a368-e629-4c38-8d07-68fa4fcd6a69
HTML("""
<div style='text-align:left; font-family:monospace; line-height:1.8'>
<b>Link para o Notebook:</b> <a href="https://git.tiago.pt/ISEL_ME-2/TL5/TL5_MEII_2627_51N1_G3.jl">TL5_MEII_2627_51N1_G3.jl</a><br>
<b>Relatórios de ME-II:</b> <a href="https://git.tiago.pt/ISEL_ME-2/">git.tiago.pt/ISEL_ME-2</a>
</div>
""")

# ╔═╡ ed32cd37-3b8b-439a-9c96-ca7da5e7a061
md"""
---

$(html"<p><center style='font-size:19px;font-family:monospace'><b>TRANSITÓRIOS DE MÁQUINAS ELÉCTRICAS</b></center></p>")

$(html"<p><center style='font-size:19px;font-family:monospace'>RELATÓRIO</center></p>")

$$\colorbox{Bittersweet}{\textcolor{white}{\textbf{TL5: Transitórios de Máquinas Eléctricas}}}$$

---
"""

# ╔═╡ 4bbbade4-c2a0-4965-8ec8-ede9186de2fc
md"""
$(html"<p><center style='line-height:1.7'><b>Instituto Superior de Engenharia de Lisboa</b><br>Instituto Politécnico de Lisboa<br>Departamento de Engenharia Electrotécnica, Energia e Automação Industrial (DEEEA)</center></p>")
"""

# ╔═╡ 8f217d9b-8848-4309-ac2c-b57fb782f2e6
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
<b>Data:</b> 10 de Dezembro de 2026
</div>
</div>
</div>
""")

# ╔═╡ 73edb666-0186-4298-a61d-c708c77e9010
md"""
# 1 - Introdução


## 1.1 - Objectivos

O trabalho laboratorial, TL5 - Transitórios de Máquinas Eléctricas, tem os seguintes objectivos:

- Distinguir os regimes transitórios das máquinas eléctricas (ME) em estudo (ME de corrente contínua e ME síncrona trifásica), examinando o comportamento e os resultados experimentais em ensaios específicos;
- Determinar os parâmetros mecânicos de uma ME a partir do ensaio de desaceleração; 
- Obter os parâmetros que caracterizam o regime dinâmico de um curto-circuito trifásico aplicado a um alternador síncrono em vazio.
"""

# ╔═╡ d41f2f9e-a0e7-4a1f-a958-cd8f5ba7ffe5
md"""
## 1.2 - Ensaios laboratoriais

Este trabalho permite uma introdução ao funcionamento dos regimes dinâmicos das ME analisadas durante as actividades laboratoriais.\
Assim, neste trabalho laboratorial é utilizado o motor de corrente contínua como exemplo para obtenção da sua equação mecânica, através dos ensaios em vazio, para determinar as perdas mecânicas, $p_{mec}$, e de desaceleração para obter os parâmetros mecânicos. A equação mecânica do motor como parte do modelo matemático da máquina é fundamental para simulação e optimização do seu desempenho, e como base para estudos mais avançados em máquinas eléctricas e sistemas de controlo.\
A análise do regime transitório de um curto-circuito trifásico aplicado a um alternador síncrono é fundamental para o dimensionamento de equipamentos de protecção, como disjuntores e relés. Este estudo permite garantir que os dispositivos sejam capazes de suportar e interromper correntes de defeito elevadas, assegurando assim a integridade e a segurança do sistema eléctrico onde a máquina síncrona esteja integrada.


**Máquina de corrente contínua**

- Ensaio em vazio do motor de corrente contínua (utilizar excitação em derivação ou independente) para separação de perdas mecânicas e magnéticas, $p_{(mec+Fe)}$;
- Ensaio de desaceleração do motor de corrente contínua para determinação dos parâmetros mecânicos: momento de inércia, $J$, coeficiente de atrito dinâmico, $K_d$, e coeficiente de atrito estático, $K_e$.

**Máquina síncrona de polos salientes**

- Ensaio do alternador à tensão nominal em vazio, submetido a um curto-circuito trifásico.

"""

# ╔═╡ cd6d3267-4cf1-436f-aeaf-f37f48ca1eab


# ╔═╡ 58642ad2-3aeb-4c55-ac3a-0cd1cd7bfaaf
md"""
# 2 - Procedimentos de ensaios
"""

# ╔═╡ e51a2abf-e00d-4b80-aee4-9a740a8d8244
md"""
Nesta secção apresentam-se os procedimentos de ensaios, partindo dos esquemas necessários, material utilizado e a condução de trabalho relativa a cada ensaio experimental.
"""

# ╔═╡ ae2dd8d9-7774-42d9-8daa-de671c778558
md"""
## 2.1 - Esquema de ligações
"""

# ╔═╡ 684c6152-63c6-47c4-a20d-d34bf2cc033b
let
# raw_url -> on github draw.io file click the "Raw" button (top right, of file view) and then copy the URL from your browser address bar:	
   raw_url = "https://raw.githubusercontent.com/Ricardo-Luis/me-2/refs/heads/main/draw/TL5/MotorDC_MaqSinc.drawio"
   
# Adjustable settings:
   iframe_width = 690
   iframe_height = 400
# 1 = fit diagram to iframe size (keeps aspect ratio); 0 = original diagram size
   fit = 0  

# viewer_url build   
   viewer_url = "https://viewer.diagrams.net/?highlight=0000ff&edit=_blank&layers=1&nav=1&fit=$(fit)#U" * raw_url

# HTML
   HTML("""
   <div style="text-align: center;">
       <iframe frameborder="0" 
               style="width:$(iframe_width)px; height:$(iframe_height)px; border: 1px solid #ddd;" 
               src="$(viewer_url)">
       </iframe>
   </div>
   """)
end

# ╔═╡ 2324d582-e948-40d9-a5ca-e7af0c5d9321
md"""
[^Fig_1]: Esquema de ligações para os ensaios na máquina de corrente contínua e na máquina síncrona de polos salientes.
"""

# ╔═╡ 5fdb7601-2f73-4f08-8517-668df1886c33
aside((md"""
!!! info "Bancada"
	Foi utilizada a **bancada n.º 3**: motor de corrente contínua Elektromotoren Werke Kaiser (5,5 kW; 220 V; 29 A) e alternador síncrono trifásico Leroy-Somer de pólos salientes, sem barras amortecedoras (9 kVA; 400 V; 12 A; 1500 rpm).
"""), v_offset=80)

# ╔═╡ 6161d57a-030f-4c47-8b35-41b1425146d4
md"""
## 2.2 - Material utilizado
"""

# ╔═╡ 6359c098-d334-42ac-960f-190c73695606
md"""Equipamento utilizado: $(@bind bancada Select([
		"B#2" => "Bancada n.º 2",
		"B#3" => "Bancada n.º 3",
		"B#4" => "Bancada n.º 4",
		"B#5" => "Bancada n.º 5",
		"B#CA" => "Grupo conversor CC/CA"]; default="B#3")), do Laboratório de Máquinas Eléctricas.
"""

# ╔═╡ a468e6c6-8987-41dd-adfc-27f9c37e297c
let
# ============================ Workbench n.º 2 ===================================
	if bancada=="B#2"
		md"""
		
**Máquinas eléctricas**

Foram utilizadas as máquinas eléctricas: motor CC e alternador síncrono 3~ de polos salientes (sem barras amortecedoras) da **bancada n.º 2**:

- Motor CC (5.5kW; 1500-2000rpm; 220V; 29A): 
Elektromotoren Werke Kaiser (fabricante) 

|   V   |   A   |   kW   |   rpm   |
|:-----:|:-----:|:------:|:-------:|
|  178  |   29  |   4.4  |   1200  |
|  220  |   29  |   5.5  |   1500  |
|  220  |   29  |   5.5  |   2000  |
|       |       |        |         |
|  220  | 0.59 ... 0.35A | (excit.) |

\
		
- Alternador síncrono trifásico (9kVA; 400V-50Hz (Y); 12A; 1500rpm):
Leroy-Somer (fabricante)

|         |      |            |       |          |     |       |      |
|:-------:|:----:|:----------:|:-----:|:--------:|:---:|:-----:|:----:|
| **kW**  |   7  |  **cos φ** |  0.8  | **Y: V** | 400 | **A** |  12  | 
| **kVA** |   9  |  **cos φ** |  0.8  | **Y: V** | 400 | **A** |  12  |
| **rpm** | 1500 |   **Ph**   |  3    |  **Hz**  |  50 |       |      |
|         |      | **Excit.** |  SEP  |   **V**  | 37.3 | **A** | 2.07 |

\

- Dínamo taquimétrico: Poli (fabricante)
  - Modelo: FRB11
  - Constante de velocidade: 20.55 mV/rpm
  - Velocidade máxima: 5000rpm

\

**Equipamento de medida**

- 1 osciloscópio digital: Rigol MSO5074 
- 1 sonda diferencial de tensão: Testec, TT - SI9001, calibre 1:100 (± 700V)
- 2 sondas de corrente de efeito de Hall: Micsig, CP2100A, calibre 0,01V/A (100A)
- 1 Ohmímetro: BK Precision, modelo 2840
- 1 multímetro (voltímetro): UNI-T, UT132C
- 1 pinça multimétrica (amperímetro): PeakTech, modelo 4350
- 1 taquímetro digital: Chauvin Arnoux, CA 25
"""

# ================================================================================
# ============================ Workbench n.º 3 ===================================		
	elseif bancada=="B#3"
		md"""
		
**Máquinas eléctricas**

Foram utilizadas as máquinas eléctricas: motor CC e alternador síncrono 3~ de polos salientes (sem barras amortecedoras) da **bancada n.º 3**:


- Motor CC (5.5kW; 1500-2000rpm; 220V; 29A): 
Elektromotoren Werke Kaiser (fabricante) 

|   V   |   A   |   kW   |   rpm   |
|:-----:|:-----:|:------:|:-------:|
|  178  |   29  |   4.4  |   1200  |
|  220  |   29  |   5.5  |   1500  |
|  220  |   29  |   5.5  |   2000  |
|       |       |        |         |
|  220  | 0.59 ... 0.35A | (excit.) |

\
		
- Alternador síncrono trifásico (9kVA; 400V-50Hz (Y); 12A; 1500rpm):
Leroy-Somer (fabricante)

|         |      |            |       |          |     |       |      |
|:-------:|:----:|:----------:|:-----:|:--------:|:---:|:-----:|:----:|
| **kW**  |   7  |  **cos φ** |  0.8  | **Y: V** | 400 | **A** |  12  | 
| **kVA** |   9  |  **cos φ** |  0.8  | **Y: V** | 400 | **A** |  12  |
| **rpm** | 1500 |   **Ph**   |  3    |  **Hz**  |  50 |       |      |
|         |      | **Excit.** |  SEP  |   **V**  | 42.8 | **A** | 2.38 |

\

- Dínamo taquimétrico: Poli (fabricante)
  - Modelo: FRB11
  - Constante de velocidade: 20.29 mV/rpm
  - Velocidade máxima: 5000rpm

\

**Equipamento de medida**

- 1 osciloscópio digital: Rigol MSO5074 
- 1 sonda diferencial de tensão: Testec, TT - SI9001, calibre 1:100 (± 700V)
- 2 sondas de corrente de efeito de Hall: Micsig, CP2100A, calibre 0,01V/A (100A)
- 1 Ohmímetro: BK Precision, modelo 2840
- 1 multímetro (voltímetro): UNI-T, UT132C
- 1 pinça multimétrica (amperímetro): PeakTech, modelo 4350
- 1 taquímetro digital: Chauvin Arnoux, CA 25
"""

# ================================================================================
# ============================ Workbench n.º 4 ===================================			
	elseif bancada=="B#4"
		md"""
		
**Máquinas eléctricas**

Foram utilizadas as máquinas eléctricas: motor CC e alternador síncrono 3~ de polos salientes (com barras amortecedoras) da **bancada n.º 4**:


- Motor CC (6.5kW; 1500-2250rpm; 220V; 35A): 
Elektromotoren Werke Kaiser (fabricante) 

|   V   |   A   |   kW   |   rpm   |
|:-----:|:-----:|:------:|:-------:|
|  220  |   35  |   6.5  |   1500  |
|  220  |   35  |   6.5  |   2250  |
|       |       |        |         |
|       | 0.54 ... 0.24A | (excit.) |

\
		
- Alternador síncrono trifásico (4.1kVA; 380V-50Hz (Y); 6.2A; 1500rpm):
Leroy-Somer (fabricante)

|         |      |            |       |          |     |       |      |
|:-------:|:----:|:----------:|:-----:|:--------:|:---:|:-----:|:----:|
| **kW**  | 3.28 |  **cos φ** |  0.8  | **Δ: V** | 220 | **A** | 10.8 | 
| **kVA** |  4.1 |  **cos φ** |  0.8  | **Y: V** | 380 | **A** | 6.2  |
| **rpm** | 1500 |   **Ph**   |  3    |  **Hz**  |  50 |       |      |
|         |      | **Excit.** |  SEP  |   **V**  | 17  | **A** |  33  |

\

- _Encoder_ com saída taquimétrica: BEI Ideacod (fabricante)
  - Modelo: NHT912596R/1800/P/3000
  - Constante de velocidade: 3.2 mV/rpm
  - Velocidade máxima: 6000rpm

\

**Equipamento de medida**

- 1 osciloscópio digital: Rigol MSO5074 
- 1 sonda diferencial de tensão: Testec, TT - SI9001, calibre 1:100 (± 700V)
- 2 sondas de corrente de efeito de Hall: Micsig, CP2100A, calibre 0,01V/A (100A)
- 1 Ohmímetro: BK Precision, modelo 2840
- 1 multímetro (voltímetro): UNI-T, UT132C
- 1 pinça multimétrica (amperímetro): PeakTech, modelo 4350
- 1 taquímetro digital: Chauvin Arnoux, CA 25
"""

# ================================================================================
# ============================ Workbench n.º 5 ===================================
	
	elseif bancada=="B#5"
		md"""
		
**Máquinas eléctricas**

Foram utilizadas as máquinas eléctricas: motor CC e alternador síncrono 3~ de polos salientes (com barras amortecedoras) da **bancada n.º 5**:


- Motor CC (6.5kW; 1500-2250rpm; 220V; 35A): 
Elektromotoren Werke Kaiser (fabricante) 

|   V   |   A   |   kW   |   rpm   |
|:-----:|:-----:|:------:|:-------:|
|  220  |   35  |   6.5  |   1500  |
|  220  |   35  |   6.5  |   2250  |
|       |       |        |         |
|       | 0.54 ... 0.24A | (excit.) |

\
		
- Alternador síncrono trifásico (4.1kVA; 380V-50Hz (Y); 6.2A; 1500rpm):
Leroy-Somer (fabricante)

|         |      |            |       |          |     |       |      |
|:-------:|:----:|:----------:|:-----:|:--------:|:---:|:-----:|:----:|
| **kW**  | 3.28 |  **cos φ** |  0.8  | **Δ: V** | 220 | **A** | 10.8 | 
| **kVA** |  4.1 |  **cos φ** |  0.8  | **Y: V** | 380 | **A** | 6.2  |
| **rpm** | 1500 |   **Ph**   |  3    |  **Hz**  |  50 |       |      |
|         |      | **Excit.** |  SEP  |   **V**  | 17  | **A** |  33  |

\

- Dínamo taquimétrico: oemer (fabricante)
  - Modelo: 3R 20
  - Constante de velocidade: 20.52 mV/rpm
  - Velocidade máxima: 8000rpm

\

**Equipamento de medida**

- 1 osciloscópio digital: Rigol MSO5074 
- 1 sonda diferencial de tensão: Testec, TT - SI9001, calibre 1:100 (± 700V)
- 2 sondas de corrente de efeito de Hall: Micsig, CP2100A, calibre 0,01V/A (100A)
- 1 Ohmímetro: BK Precision, modelo 2840
- 1 multímetro (voltímetro): UNI-T, UT132C
- 1 pinça multimétrica (amperímetro): PeakTech, modelo 4350
- 1 taquímetro digital: Chauvin Arnoux, CA 25
		"""

# ================================================================================
# ============================ DC-AC conversion group ============================
	elseif bancada=="B#CA"
		md"""
		
**Máquinas eléctricas**

Foram utilizadas as máquinas eléctricas: motor CC e alternador síncrono 3~ de polos salientes (com barras amortecedoras) do **grupo conversor CC-CA**:


- Motor CC (12.5kW; 1200-2000rpm; 220V; 63A): 
Elektromotoren Werke Kaiser (fabricante) 

|   V   |   A   |   kW   |   rpm   |
|:-----:|:-----:|:------:|:-------:|
|  220  |   63  |   15.5 |   1200  |
|  220  |   63  |   12.5 |   2000  |
|       |       |        |         |
|  250  | 0.9 ... 0.35A | (excit.) |

\
		
- Alternador síncrono trifásico (10kVA; 400V-50Hz (Y); 15.2A; 1500rpm):
Leroy-Somer (fabricante)

|         |      |            |       |          |     |       |      |
|:-------:|:----:|:----------:|:-----:|:--------:|:---:|:-----:|:----:|
| **kW**  |   8  |  **cos φ** |  0.8  | **Δ: V** | 220 | **A** | 26.2 | 
| **kVA** |  10  |  **cos φ** |  0.8  | **Y: V** | 380 | **A** | 15.2 |
| **rpm** | 1500 |   **Ph**   |  3    |  **Hz**  |  50 |       |      |
|         |      | **Excit.** |  SEP  |   **V**  | 100 | **A** | 0.50 |

\

- Dínamo taquimétrico: RADIO-ENERGIE (fabricante)
  - Modelo: REo 444
  - Constante de velocidade: 58 mV/rpm
  - Velocidade máxima: 9000rpm

\

**Equipamento de medida**

- 1 osciloscópio digital: Rigol MSO5074 
- 1 sonda diferencial de tensão: Testec, TT - SI9001, calibre 1:100 (± 700V)
- 2 sondas de corrente de efeito de Hall: Micsig, CP2100A, calibre 0,01V/A (100A)
- 1 Ohmímetro: BK Precision, modelo 2840
- 1 multímetro (voltímetro): UNI-T, UT132C
- 1 pinça multimétrica (amperímetro): PeakTech, modelo 4350
- 1 taquímetro digital: Chauvin Arnoux, CA 25

\

**Equipamento de protecção**
- Protetores auriculares 3M™ PELTOR™ H510A, redução de ruído até 27dB
"""
	end
end	

# ╔═╡ 4d4e1abb-7063-4da4-b3a8-038499a94f97


# ╔═╡ 0ac3d670-a191-49e5-9242-e06e2230d8dc
md"""
## 2.3 - Condução do trabalho
"""

# ╔═╡ b7c67c72-bf87-4e5d-8169-1fe73e977f9d
md"""
### 2.3.1 - Motor CC
### 2.3.1.1 - Ensaio em vazio para separação: $\; p_{\rm{mec+Fe}}$
"""

# ╔═╡ d015d7ea-8412-4bf3-8d4e-d8b895a5ee8f
md"""

Na literatura de máquinas eléctricas este ensaio é denominado por teste de Swinburne, [^1], [^2], podendo ser executado num motor de corrente contínua de excitação separada ou de excitação derivação.

1. Montagem do ensaio experimental de acordo com o esquema de ligações, [^Fig_1];
1. Ligar o circuito de excitação. Verificar e ajustar a corrente de campo para o valor máximo $($reóstato de campo no mínimo, $R_c=0)$;
1. Proceder ao arranque do motor de forma suave, através da regulação da tensão do induzido (usando o auto-transformador + ponte de díodos trifásica de onda completa), até atingir a velocidade nominal;
1. Verificar qual a tensão do induzido necessária quando o reóstato de campo estiver no valor máximo, para manter a velocidade nominal constante durante todo o ensaio.
1. O passo anterior permite ter uma ideia dos intervalos de variação da tensão do induzido para se obter um conjunto de pelo menos $10$ leituras; 
1. Partindo de $R_c=0\; \Omega$, e velocidade nominal, registar o par de valores da tensão e corrente do induzido, $(U_a, I_a)$;
1. Próximas leituras, $(U_a, I_a)$: a cada diminuição sucessiva da tensão do induzido e aumento do reóstato de campo (para manter a velocidade do motor constante);
1. Após a última leitura, desligar a tensão do induzido e depois o circuito de excitação do motor;
1. No final ou no início da experiência laboratorial, efectuar a medição da resistência do enrolamento do induzido do motor, terminais: $(\rm{GA-HB})$.
"""

# ╔═╡ f990c30b-bab5-4937-8117-2abb82b3b2d0
md"""
!!! note "Nota do grupo sobre o ensaio em vazio"
	Foi difícil manter a velocidade constante em 1500 rpm: o ajuste conjunto da tensão do induzido e do reóstato de campo é sensível e a velocidade oscilava. Alguns pares ``(U_a, I_a)`` foram registados a velocidades entre **≈1490 e ≈1510 rpm**, sem registo da velocidade exacta de cada ponto.
	No último ponto ($U_a = 79\;\rm V$) o reóstato de campo já estava no limite e não permitia enfraquecer mais o campo; a velocidade medida com o taquímetro foi de **1274,9 rpm**. A secção 4.1.3 analisa o efeito destes desvios.
"""

# ╔═╡ fcd5fea9-c3a3-4480-8242-75b3cce8d099


# ╔═╡ 3dc2f1ac-cdd0-460c-803f-47b6e91fc618
md"""
### 2.3.1.2 - Ensaio de desaceleração
"""

# ╔═╡ ced15987-9ff1-4214-b30d-78e3805d9212
md"""
O procedimento experimental deste ensaio, para a determinação do momento de inércia de uma máquina, vem descrito na literatura de máquinas eléctricas em [^3].
"""

# ╔═╡ 8359da3d-375d-4a74-a49d-adc8e4611bab
md"""
1. Montagem do ensaio experimental de acordo com o esquema de ligações, incluindo a ligação da taquigeradora a um dos canais do osciloscópio digital, [^Fig_1];
1. Ligar o circuito de excitação. Verificar e ajustar a corrente de campo para o valor máximo $($reóstato de campo no mínimo, $R_c=0)$;
1. Proceder ao arranque do motor de forma suave, através da regulação da tensão do induzido (usando o auto-transformador + ponte de díodos trifásica de onda completa), até atingir a velocidade nominal;
1. Preparar o osciloscópio digital para registar a evolução temporal da velocidade, ajustando ganhos horizontal e vertical;
1. Desligar a tensão do induzido e visualizar a curva de desaceleração no osciloscópio. Gravar os registos de imagem e dados CSV do osciloscópio numa _pen drive_ USB;
1. Desligar o circuito de excitação do motor.
"""

# ╔═╡ 3be5a557-c355-466f-b439-e31d86823593


# ╔═╡ d496fd8e-111c-4f94-bef4-37d08010e8b0
md"""
### 2.3.2 - Ensaio de curto-circuito trifásico do alternador síncrono em vazio
"""

# ╔═╡ 2a460ffd-8507-4b9e-b367-6c6448329a9e
md"""
1. Montagem do ensaio experimental de acordo com o esquema de ligações, incluindo as ligações ao osciloscópio (CH1: corrente do estator; CH2: corrente de excitação), [^Fig_2];
1. Ligar o motor de corrente contínua e ajustar para a velocidade nominal do alternador;
1. Ajustar a corrente de campo do alternador para obter a tensão nominal em vazio;
1. Preparar o osciloscópio digital para registar a evolução das correntes durante o ensaio de curto-circuito, ajustando ganhos horizontal e vertical e janela de captura;
1. Proceder à manobra de curto-circuito através do disjuntor/contactor considerado na montagem para esse efeito;
1. Visualizar o ensaio no osciloscópio. Gravar os registos de imagem e dados CSV do osciloscópio numa _pen drive_ USB;
1. Desfazer o curto-circuito;
1. Desligar o circuito de excitação do alternador;
1. Desligar o motor de corrente contínua.
"""

# ╔═╡ 663dee2f-75f6-4923-8c21-fc9daac8d095
md"""
# 3 - Resultados experimentais
"""

# ╔═╡ a8740a11-78f2-418f-94fe-b98fde0ef992
md"""
## 3.1 - Motor CC
"""

# ╔═╡ d77d021c-7d48-43ce-8ea4-4e2571bd1491
md"""
### 3.1.1 - Ensaio em vazio para separação: $\; p_{\rm{mec+Fe}}$
"""

# ╔═╡ cdbe0d0c-ce72-405f-a80a-a52df24c6c03
U = [216, 200, 184, 171, 155, 139, 124, 110, 95, 79] # tensão do induzido, V

# ╔═╡ 66a50cc3-7bea-45d0-908f-b12c529e82f2
Ia = [1389, 1422, 1449, 1521, 1652, 1729, 1836, 2084, 2311, 2061] # corrente do induzido, mA

# ╔═╡ 0c01a577-f171-4b3f-89ee-5d9e12dae9d4
n_ens = [1500, 1500, 1500, 1500, 1500, 1500, 1500, 1500, 1500, 1274.9] # velocidade de cada leitura, rpm (nominal; ver nota)

# ╔═╡ c9fa91ea-90ef-4064-ac2a-3509d11077ff
md"""
Os nove primeiros pontos foram obtidos com a velocidade nominalmente em 1500 rpm (na prática entre ≈1490 e ≈1510 rpm). O último ponto foi obtido a 1274,9 rpm, por o reóstato de campo ter atingido o limite. Leituras feitas com o multímetro UNI-T UT132C (tensão) e a pinça PeakTech 4350 (corrente); a velocidade do último ponto com o taquímetro Chauvin Arnoux C.A 25.
"""

# ╔═╡ 5098a9ca-89f7-4f6d-8bfc-9eb18110e176
data1 = DataFrame("U (V)" => U, "Ia (mA)" => Ia, "n (rpm)" => n_ens)

# ╔═╡ 4aaf3368-5614-4aef-ae4a-400efcf74895
md"""
Resistência do induzido (Ω):
"""

# ╔═╡ 881564ee-5219-451f-8346-658f0aa4972f
Rᵢ = 0.8   # resistência do induzido medida entre GA-HB, Ω

# ╔═╡ e9dd8aa4-5377-4877-9569-0720cda2504a
md"""
As perdas mecânicas e do ferro,  $p_{(mec+Fe)}$, do motor de excitação separada em vazio são dadas por:

$p_{(mec+Fe)} = U \; I_a - R_a \; I_a^2$
"""

# ╔═╡ c7773506-b308-431d-adb2-0c55c72e8879
pₗₒₛₛₑₛ = U .* (Ia/1000) .- Rᵢ * (Ia/1000).^2

# ╔═╡ fb684796-9a16-41f2-bfe4-a4cb9160c265
begin
	scatter(U[1:end-1], pₗₒₛₛₑₛ[1:end-1], xaxis=[0,240], yaxis=[0, 400], xlabel="Tensão (V)",
					ylabel="Perdas mecânicas e do ferro (W)", label="pontos a ≈1500 rpm", legend=:bottomright)
	scatter!([U[end]], [pₗₒₛₛₑₛ[end]], m=:x, ms=7, label="ponto a $(n_ens[end]) rpm")
end

# ╔═╡ 8e400126-63be-41db-b264-f3bbc7cda806
aside((md"""
!!! info "Ficheiros de dados"
	Os ficheiros CSV do osciloscópio (`desace0.csv` e `curto0.csv`) são lidos da pasta `data/` junto ao *notebook*. Se não existirem localmente, são descarregados do URL indicado (pasta `TL5/data` do repositório do grupo no GitHub).
"""), v_offset=115)

# ╔═╡ 07fe612f-3742-4d1b-bc90-c1fdf8bab30f
md"""
### 3.1.2 - Ensaio de desaceleração
"""

# ╔═╡ b6805114-cac1-4866-ba9e-312946b7feb4
md"""
Acesso ao ficheiro de dados (CSV) do osciloscópio:
"""

# ╔═╡ a0e94996-dc43-4967-bda2-7cc9498a1eeb
begin
	# Ficheiro local (pasta "data" junto ao notebook) ou, em alternativa, URL de descarga directa
	ficheiro_desac = joinpath(@__DIR__, "data", "desace0.csv")
	url_file = "https://raw.githubusercontent.com/gualdrapa/ISEL_ME-2/main/TL5/data/desace0.csv"
end

# ╔═╡ bb9916c2-47ee-403b-8382-ef41fbca57c3
CSV_Mcc = isfile(ficheiro_desac) ? read(ficheiro_desac) : HTTP.get(url_file).body;

# ╔═╡ 058f892b-1705-4821-bd6c-813fc6f30a78
data_Mcc = CSV.read(IOBuffer(CSV_Mcc), DataFrame) # registo do ensaio de desaceleração

# ╔═╡ 4193cb25-de59-49bb-a329-4c173ca18f8e
tempo = data_Mcc[!,1]; # extractaing time data

# ╔═╡ 1ba364ee-8920-4a9f-ad36-29d882f560eb
CH1_Mcc = data_Mcc[!,2]; # extractaing CH1 voltages data

# ╔═╡ 488a36a0-fef6-475d-9f69-56801f0059f7


# ╔═╡ fe4db7cb-f5fb-48d5-a26c-241a153ac55d
md"""
#### 3.1.2.1 - Decimação de dados do osciloscópio
"""

# ╔═╡ e8dece0d-9a75-4e67-80ff-118603691c1e
md"""
A decimação é uma técnica para reduzir a quantidade de dados mantendo apenas uma amostra de pontos regularmente espaçados. Por exemplo, se temos 1 milhão de pontos e aplicamos uma decimação de factor 10, ficamos apenas com 100.000 pontos (1 em cada 10).
Porquê usar decimação?

- **Velocidade:** Menos pontos = cálculos mais rápidos
- **Memória:** Reduz o uso da memória RAM do computador
- **Visualização:** Gráficos mais fluidos
"""

# ╔═╡ 6c48f0d5-70cb-4cfa-80a2-2a3f2f5e84b1
begin
	time_diff_Mcc = data_Mcc[1000, "Time(s)"] - data_Mcc[1, "Time(s)"]
	original_timestep_Mcc = time_diff_Mcc / 999
	md"""Original _time step_: $(round(original_timestep_Mcc*1e6, digits=2)) μs"""
end

# ╔═╡ 22598e72-fd83-4556-8a83-d1f32b919585
md""" **Decimação?** $(@bind dec_Mcc Select([
		"original" => "Dados originais (Sem decimação)",
		"10x" => "Decimação 10x (1 em cada 10 pontos)",
		"100x" => "Decimação 100x (1 em cada 100 pontos)",
		"1000x" => "Decimação 1000x (1 em cada 1000 pontos)",
		]; default="100x"))
"""

# ╔═╡ 3ea09b6d-e0a3-44fd-a0fa-99d4c6933321
# Data reduction for oscilloscope data
# Choose reduction strategy based on your analysis needs:
if dec_Mcc == "original"
	data_cc = data_Mcc
elseif dec_Mcc == "10x"
	# Option 1: 10 μs timestep (10x reduction)
	data_5_cc_us = data_Mcc[1:10:end, :]
	data_cc = data_5_cc_us
elseif dec_Mcc == "100x"	
	# Option 2: 100 μs timestep (100x reduction)
	data_50_cc_us = data_Mcc[1:100:end, :]
	data_cc = data_50_cc_us
elseif dec_Mcc == "1000x"
	# Option 3: 1 ms timestep (1000x reduction)
	data_500_cc_us = data_Mcc[1:1000:end, :]
	data_cc = data_500_cc_us
end

# ╔═╡ af146314-12f3-4e2c-a8cd-86e9f487e012
begin
	t_cc=data_cc[!,1]
	ch1_cc=data_cc[!,2]
	t_cc, ch1_cc 			# data of each column: time (s), CH1 (V)
end

# ╔═╡ c447185a-f13d-4d11-8233-1f572db1f917
md"""
#### 3.1.2.2 -- Gráfico de desaceleração
"""

# ╔═╡ a8708162-de5d-4681-a23c-1c1019e9e3a5
md"""
**Transposição para escala de velocidade (V -> rpm):**
"""

# ╔═╡ f917bfd2-d302-4845-88b3-fbf2127c054a
md"""
Ganho da sonda diferencial de tensão:
"""

# ╔═╡ ca9b9f44-bd2b-4baa-911c-ed2f09c009a0
Volt_probe = 1/100  	# 1V -> 100V

# ╔═╡ b1cb4e93-b317-4ce9-a3db-39acacd19fa1
md"""
Factor de sonda configurado no canal CH1 do osciloscópio:
"""

# ╔═╡ 58b07e75-c184-48bc-bff8-64607e7f554a
Osc_X = 10  	# factor de sonda definido no osciloscópio (10×)

# ╔═╡ 9c9af988-29f2-4bc6-b03f-56e694c27de3
md"""
Ganho do dínamo taquimétrico (V/rpm):
"""

# ╔═╡ ba7bd9cf-44b4-40b5-a1d3-159f599e998f
begin

# ============================ Workbench n.º 2 ===================================
	
	if bancada=="B#2"

		Tacho_gain = 20.55/1000 # V/rpm

# ================================================================================
# ============================ Workbench n.º 3 ===================================
	
	elseif bancada=="B#3"

		Tacho_gain = 20.29/1000 # V/rpm

# ================================================================================
# ============================ Workbench n.º 4 ===================================
	
	elseif bancada=="B#4"

		Tacho_gain = 3.20/1000 # V/rpm
		
# ================================================================================
# ============================ Workbench n.º 5 ===================================
	
	elseif bancada=="B#5"

		Tacho_gain = 20.52/1000 # V/rpm

# ================================================================================
# ============================ DC-AC conversion group ============================
	
	elseif bancada=="B#CA"

		Tacho_gain = 58.00/1000 # V/rpm

# ================================================================================

	end
	Text("Tacho_gain = $(round(Tacho_gain, digits=5)) V/rpm")
end

# ╔═╡ d41137aa-61f1-4efe-b3dd-6cba76026ecc


# ╔═╡ 43749024-ed93-41b0-9f62-e458e2abcfd5
velocidade = ch1_cc ./ (Volt_probe*Osc_X) ./ Tacho_gain  # rpm

# ╔═╡ 0d3b2041-9633-44bf-a09f-0d0626205826
md"""
Ajustar o instante t=0 para o início do ensaio: ``\Delta t (s)=`` $(@bind Δt_cc Slider(0:0.01:6; default=2.2, show_value=true))
"""

# ╔═╡ 169ab7ab-14b1-4997-889c-6e7e1ff80147
plot(t_cc.-Δt_cc, velocidade, ylabel="Velocidade (rpm)", xlabel="Tempo (s)", 		 							  label=:none)

# ╔═╡ d3990929-d654-416b-b6e5-70eb74ffdb34
md"""
Captura do ecrã do osciloscópio no ensaio de desaceleração (CH1: tensão do dínamo taquimétrico):
"""

# ╔═╡ e6d2158c-f3d4-444f-9d8b-19275bce6e18
imagem_osc("DS1")

# ╔═╡ 1b934ab4-2f1f-4fee-8aba-02185c2e12d2
function imagem_osc(chave)
	d = joinpath(@__DIR__, "images")
	f = isdir(d) ? filter(x -> occursin(chave, x), readdir(d)) : String[]
	isempty(f) ? md"*(imagem não encontrada em images/)*" : LocalResource(joinpath(d, first(f)), :width => 650)
end

# ╔═╡ 85f60edb-7ed6-4684-a332-488874658a59
aside((md"""
!!! info "Curto-circuito"
	Registo `curto0.csv`: CH1 corrente de linha do estator (sonda Micsig CP2100A, 10 mV/A, calibre 100 A); CH2 corrente de excitação. Taxa de amostragem de 2 MSa/s (0,5 μs), janela de −50 ms a 450 ms.
"""), v_offset=155)

# ╔═╡ 43a89c9e-85a1-49f9-852f-b02fed01dd0c
md"""
## 3.2 -- Transitório de curto-circuito no alternador
"""

# ╔═╡ 3d129e5b-cb06-47b0-9490-f8391a9d120c
md"""
Acesso ao ficheiro de dados (CSV):
"""

# ╔═╡ df3ba2f9-aaf4-4579-89ad-69113ce5dc8e
begin
	ficheiro_cc = joinpath(@__DIR__, "data", "curto0.csv")
	url = "https://raw.githubusercontent.com/gualdrapa/ISEL_ME-2/main/TL5/data/curto0.csv"
end

# ╔═╡ a9c02270-4c71-490a-928f-d465e8764576
CSV_SC = isfile(ficheiro_cc) ? read(ficheiro_cc) : HTTP.get(url).body;

# ╔═╡ 3ce227cc-37a2-4cd0-be06-d90e1cb23e0b
data_osc_SC = CSV.read(IOBuffer(CSV_SC), DataFrame) # registo do curto-circuito

# ╔═╡ 8a565e25-34f2-459d-819f-c88cbc6d9c15


# ╔═╡ 1660096b-1f6f-426c-8a4b-5ab59e17bc10
md"""
### 3.2.1 -- Decimação de dados do osciloscópio
"""

# ╔═╡ d365359b-6759-44c3-bf09-c35dadd62b29
md"""
A decimação é uma técnica para reduzir a quantidade de dados mantendo apenas uma amostra de pontos regularmente espaçados. Por exemplo, se temos 1 milhão de pontos e aplicamos uma decimação de factor 10, ficamos apenas com 100.000 pontos (1 em cada 10).
Porquê usar decimação?

- **Velocidade:** Menos pontos = cálculos mais rápidos
- **Memória:** Reduz o uso da memória RAM do computador
- **Visualização:** Gráficos mais fluidos
"""

# ╔═╡ 14584720-6811-4774-9fc0-54ce524c89c4
begin
	# Calculate original timestep from time column
	# Use points far apart to avoid rounding issues
	time_diff = data_osc_SC[1000, "Time(s)"] - data_osc_SC[1, "Time(s)"]  # Use points further apart
	original_timestep = time_diff / 999  # Divide by number of intervals
	md"""Original _time step_: $(round(original_timestep*1e6, digits=2)) μs"""
end

# ╔═╡ 258ecb33-9396-4d9c-afe4-871fd165b014


# ╔═╡ 866265b0-4c95-41ee-ad33-828868cf7fa9
md""" Decimação? $(@bind decSC Select([
		"original" => "Dados originais (Sem decimação)",
		"10x" => "Decimação 10x (1 em cada 10 pontos)",
		"100x" => "Decimação 100x (1 em cada 100 pontos)",
		"1000x" => "Decimação 1000x (1 em cada 1000 pontos)",
		]; default="100x"))
"""

# ╔═╡ 3355f4d0-fc6f-4b2c-88a3-79e2a3f93b60
# Data reduction for oscilloscope data
# Choose reduction strategy based on your analysis needs:

if decSC == "original"
	data_SC = data_osc_SC
elseif decSC == "10x"
	# Option 1: 10 μs timestep (10x reduction)
	data_5us = data_osc_SC[1:10:end, :]
	data_SC = data_5us
elseif decSC == "100x"	
	# Option 2: 100 μs timestep (100x reduction)
	data_50us = data_osc_SC[1:100:end, :]
	data_SC = data_50us
elseif decSC == "1000x"
	# Option 3: 1 ms timestep (1000x reduction)
	data_500us = data_osc_SC[1:1000:end, :]
	data_SC = data_500us
end

# ╔═╡ 7d7befd2-5c57-401e-aa11-c922b301a6cf
begin
	t_SC=data_SC[!,1]
	ch1_SC=data_SC[!,2]
	ch2_SC=data_SC[!,3]
	t_SC, ch1_SC, ch2_SC 	# data of each column: time (s), CH1 (V), CH2 (V)
end

# ╔═╡ 2c36c4b8-6fd9-4c7e-b448-b723c9845fbd
aside((md"""
!!! warning "Atenção"
	O primeiro pico da corrente do estator ($\approx 112\;\rm A$) excede o calibre de 100 A da sonda de corrente. Os primeiros meios-ciclos podem estar afectados por saturação da sonda (ver secção 4.3.6).
"""), v_offset=115)

# ╔═╡ e007c3d9-19d6-4184-8389-8da9e9c43f6f
md"""
### 3.2.2 -- Gráfico temporal das correntes
"""

# ╔═╡ 72d27ac6-ada4-42ed-8639-a5cfdba36283
md"""
Ganho das sondas de corrente de efeito de Hall:
"""

# ╔═╡ 3f20fbab-1649-4e64-ad67-82e68e9995ca
clamp_G= 10e-3; #V/A

# ╔═╡ b1614bca-bc22-4b7c-bb55-10e1a1b30198
offset_CH1 = let
	m = data_osc_SC[!, 1] .< -0.002          # antes do curto-circuito a corrente é nula
	sum(data_osc_SC[m, 2]) / count(m)       # desvio de zero da sonda, V
end

# ╔═╡ 7f3d23eb-66c6-4bdd-a777-87f165464b49
md"""
Transposição dos dados selecionados do osciloscópio para valores de corrente (CH1 e CH2):
"""

# ╔═╡ fb5393a1-fca2-4512-bf78-1a36d61f99f5
i₁ = (ch1_SC .- offset_CH1) ./ clamp_G;  # corrente de linha do estator, A (corrigido o desvio de zero)

# ╔═╡ 3ade6db8-8f2b-4de2-b981-038fe785d091
i₂ = ch2_SC / clamp_G;  # rotor current during the short-circuit test, A

# ╔═╡ 425b6829-9b2f-4fdd-be67-aeed6daade64


# ╔═╡ b37b67e2-b6c8-40d4-8a2c-0e67b4f9baa4
md"""
Ajustar o instante t=0 para o início do curto-circuito: ``\Delta t (s)=`` $(@bind Δt_SC Slider(-0.002:0.00001:0.002; default=-0.00049, show_value=true))
"""

# ╔═╡ 168fcba2-8cdb-4265-97b2-8e5911b06867
begin
	P1=plot(t_SC.+Δt_SC, i₁, xaxis=[-0.05,0.46], yaxis=[-120, 120],
			 				   ylabel="Corrente estator (A)", xlabel="Tempo (s)", label="CH1: Estator")

	P2=plot(t_SC.+Δt_SC, i₂, label="CH2: Rotor",
					  ylabel="Corrente excitação (A)", xlabel="Tempo (s)")

	plot(P1, P2, layout = (2, 1))
end

# ╔═╡ 26ec7ca4-bfd5-447f-855a-57bba51da534
md"""
Captura do ecrã do osciloscópio no curto-circuito (CH1, amarelo: corrente do estator; CH2, azul: corrente de excitação):
"""

# ╔═╡ 260d3501-efa9-45fc-a083-5765a3b75d5b
imagem_osc("DS0")

# ╔═╡ a5f5d98e-4e82-47e8-b795-66c28f1dda99
md"""
Corrente de excitação filtrada (média móvel de 10 ms), para separar a evolução lenta da ondulação introduzida pela fonte de excitação e pelo ruído da sonda:
"""

# ╔═╡ 451d41ed-27a9-403e-829a-4ba6507a8a9e
let
	dt = t_SC[2] - t_SC[1]
	w = max(1, round(Int, 0.01/dt))
	c = cumsum(vcat(0.0, i₂))
	i2m = (c[w+1:end] .- c[1:end-w]) ./ w
	tm = t_SC[1:end-w+1] .+ (w-1)*dt/2
	plot(t_SC .+ Δt_SC, i₂, alpha=0.3, label="CH2 (registo)", xlabel="Tempo (s)", ylabel="Corrente de excitação (A)")
	plot!(tm .+ Δt_SC, i2m, lw=2, label="média móvel 10 ms", ylims=(0, 3))
end

# ╔═╡ cf19d614-6eef-423d-8844-6c845dcfa352


# ╔═╡ 2f25d04e-f1d4-413d-88fc-ccc005aabf06
md"""
# 4 -- Análise de resultados
"""

# ╔═╡ e4b18448-f22c-469a-9ebf-2b9ebeaae1e5
md"""
## 4.1 -- Separação $\; p_{mec+Fe}$ 
"""

# ╔═╡ 270fa2d8-052c-4723-8abe-8c4a405c09fd
begin
	scatter(U_v, p_v, xrange=[0,250], yrange=[0,400], title="Separação de perdas mecânicas e magnéticas", label="pontos de ensaio (≈1500 rpm), \$p_{mec+Fe}\$", ylabel="\$p_{mec+Fe}\$, (W)", xlabel="\$U\$, (V)", legend=:bottomright)
	scatter!([U[end]], [pₗₒₛₛₑₛ[end]], m=:x, ms=7, label="ponto a $(n_ens[end]) rpm (excluído)")
	scatter!([U_79_eq, U_79_eq], [p_79_k1, p_79_k2], m=:diamond, label="ponto a 1274,9 rpm referido a 1500 rpm (k = 1 e 2)")
	plot!(p_fit.x, p_fit.y, lw=2, label="linha de tendência, \$p_{mec+Fe}\$")
	plot!(ΔU, p_curve, lw=2, label="extrapolação até: \$U =\$ [$(last(U_v))...0] V")
	hline!([p_curve[1]], lw=2, ls=:dash, lc=:black, label="\$p_{mec} =\$ $(round(p_curve[1], digits=1)) W")
end

# ╔═╡ d1b64d93-0b69-4e5f-b67c-5553149f5e9c


# ╔═╡ fc8898a7-0a7a-4885-baec-3b8be4b7287a
md"""
### 4.1.1 -- Cálculos auxiliares
"""

# ╔═╡ 5a1b9117-e6d3-4173-8089-0c506beaba89
md"""
Linha de tendência para as $p_{mec+Fe}$:
"""

# ╔═╡ c12054ea-bf1f-474a-b230-dc84e89bcda3
begin
	mask_v = n_ens .> 1400        # exclui o ponto registado a 1274,9 rpm
	U_v  = U[mask_v]
	Ia_v = Ia[mask_v] ./ 1000      # A
	p_v  = pₗₒₛₛₑₛ[mask_v]
end

# ╔═╡ 8ef9629b-c5eb-4b03-a404-cec08ef209fd
md"""
O ponto obtido a 1274,9 rpm não é usado no ajuste: a $p_{mec+Fe}$ depende da velocidade e a tensão também ($E \propto \Phi\,n$). Para comparação, refere-se esse ponto a 1500 rpm admitindo fluxo constante, $E' = E\,\frac{1500}{n}$ e $p' = p\left(\frac{1500}{n}\right)^k$, com $k$ entre 1 e 2 (ver 4.1.3).
"""

# ╔═╡ 0d975012-eeeb-4e0c-ae69-caf8b75ffca0
p_fit = fitexp(U_v, p_v, n=1)

# ╔═╡ c170e12d-1c24-4de5-84ae-d17f34429b73
md"""
Extrapolação das $p_{mec+Fe}$ para tensões abaixo do mínimo atingido em ensaio:
"""

# ╔═╡ 7b8a8aaa-de42-49ca-ac85-932e15f7267a
ΔU = 0:1:last(U_v)

# ╔═╡ c9cbbbbe-4094-4f40-9870-8743051b7918
p_curve = p_fit.(ΔU)

# ╔═╡ fce4385a-84a0-4fc5-ac91-76b676a2428c
begin
	n_79 = n_ens[end]
	E_79 = U[end] - Rᵢ*Ia[end]/1000
	U_79_eq = E_79*1500/n_79 + Rᵢ*Ia[end]/1000   # tensão equivalente a 1500 rpm, V
	p_79_k1 = pₗₒₛₛₑₛ[end]*(1500/n_79)            # k = 1
	p_79_k2 = pₗₒₛₛₑₛ[end]*(1500/n_79)^2          # k = 2
	(U_79_eq = round(U_79_eq, digits=1), p_79_k1 = round(p_79_k1, digits=1), p_79_k2 = round(p_79_k2, digits=1), p_ajuste = round(p_fit(U_79_eq), digits=1))
end

# ╔═╡ e4808c39-e0ee-46f6-87ed-986bb6e107bd
md"""
Ponto a 1274,9 rpm referido a 1500 rpm: a tensão equivalente fica em $(round(U_79_eq, digits=1)) V e as perdas entre $(round(p_79_k1, digits=1)) W (``k=1``) e $(round(p_79_k2, digits=1)) W (``k=2``). A linha de tendência dá $(round(p_fit(U_79_eq), digits=1)) W a essa tensão, dentro (ou perto) do intervalo, o que é coerente com a exclusão do ponto sem o contradizer.
"""

# ╔═╡ 9630dc3a-f47c-4837-b5bf-83f877f0f86a


# ╔═╡ 14f8ffdb-f860-47d0-bbba-aa212338feea
md"""
### 4.1.2 -- $\; p_{mec}\;$, (W)
"""

# ╔═╡ 77c311bb-a653-4f3d-a2d3-a214346bf2fe
pᵐᵉᶜ = round(p_curve[1], digits=1)

# ╔═╡ d15b6e92-7a2d-486b-af8f-00628601216b
md"""
### 4.1.3 -- $\; p_{Fe}\;$, (W)
"""

# ╔═╡ fb28c09d-9b60-411d-9a49-d4046390a271
pᶠᵉ = p_fit.y .- pᵐᵉᶜ   # perdas no ferro ao longo da linha de tendência, W

# ╔═╡ 9f00a6cd-a9c9-46b4-ba0d-1d701b218933
begin
	plot(p_fit.x, pᶠᵉ, lc=:blue, xrange=[0,250], yrange=[0,400], title="Separação de perdas mecânicas e magnéticas", label="\$p_{Fe}=f(U)\$", ylabel="\$p\$, (W)", xlabel="\$U\$, (V)", legend=:topleft)
	plot!(ΔU, p_curve .- pᵐᵉᶜ, lc=:blue, label=:none)
	plot!([0, first(U_v)], [pᵐᵉᶜ, pᵐᵉᶜ], label="\$p_{mec}=\$ $(pᵐᵉᶜ) W")
	plot!(p_fit.x, p_fit.y, lc=:red, lw=2, label="\$p_{mec+Fe}\$")
	plot!(ΔU, p_curve, lc=:red, lw=2, label=:none)
end

# ╔═╡ 6188fbea-678a-455e-85ec-dc61b5630f51
md"""
### 4.1.4 -- Propagação do erro: velocidade não constante no ensaio em vazio

O método de separação pressupõe velocidade constante (1500 rpm) em todos os pontos, de modo que a única grandeza que varia é o fluxo. Neste ensaio a velocidade variou entre ≈1490 e ≈1510 rpm sem que se registasse o valor exacto em cada ponto, pelo que o desvio $\delta n = \pm 10\;\rm rpm$ tem de ser tratado como uma incerteza.

**Dependência das perdas com a velocidade (fluxo constante):**

| Parcela | Binário | Potência |
|:--|:--:|:--:|
| Atrito nos rolamentos e escovas | ≈ constante | $\propto n$ |
| Ventilação | $\propto n^2$ | $\propto n^3$ |
| Histerese ($\propto f\,B^{x}$, com $f \propto n$) | — | $\propto n$ |
| Correntes de Foucault ($\propto f^2 B^2$) | — | $\propto n^2$ |

Resume-se este comportamento por $p(n) = p(1500)\left(\dfrac{n}{1500}\right)^k$. Para uma máquina deste porte, com ventilação própria moderada, $k$ estará entre 1 e 2; $k \to 3$ seria o caso extremo de perdas dominadas pela ventilação.

**Erro em cada ponto.** Derivando:

$$\frac{\delta p}{p} = k\,\frac{\delta n}{n} \qquad\Rightarrow\qquad \frac{\delta p}{p} = \pm 0{,}67\,\% \;(k=1) \;\; \text{a} \;\; \pm 1{,}33\,\% \;(k=2)$$

A abscissa também se desloca: com fluxo constante $E = U - R_a I_a \propto n$, logo $\delta U/U \approx \delta n/n = \pm 0{,}67\,\%$ (≈ ±1,4 V a 216 V).

**Erro de leitura.** De $p = U\,I_a - R_a I_a^2$:

$$\delta p_{res} = \sqrt{\left(I_a\,\delta U\right)^2 + \left[(U - 2R_a I_a)\,\delta I_a\right]^2 + \left(I_a^2\,\delta R_a\right)^2}$$

com a resolução dos aparelhos: $\delta U = 1\;\rm V$, $\delta I_a = 1\;\rm mA$, $\delta R_a = 0{,}05\;\Omega$. **Não** se incluiu a exactidão especificada pelos fabricantes (UT132C, PeakTech 4350, BK 2840), que deve ser somada a partir dos respectivos manuais. Admitindo independência, $\delta p_{tot} = \sqrt{\delta p_{vel}^2 + \delta p_{res}^2}$.
"""

# ╔═╡ d0ec579c-1e4e-47d8-bf1c-c9f1e4c45d1f
md"""
Expoente ``k`` da dependência das perdas com a velocidade: $(@bind k_vel Slider(1.0:0.1:3.0; default=2.0, show_value=true))
"""

# ╔═╡ 564744c1-8b96-4f12-8e82-c6a503d3d1b3
begin
	δn = 10.0                    # rpm
	δU = 1.0; δI = 1e-3; δR = 0.05
	δp_vel = k_vel .* (δn/1500) .* p_v
	δp_res = sqrt.((Ia_v .* δU).^2 .+ ((U_v .- 2Rᵢ .* Ia_v) .* δI).^2 .+ (Ia_v.^2 .* δR).^2)
	δp_tot = sqrt.(δp_vel.^2 .+ δp_res.^2)
	DataFrame("U (V)" => U_v, "Ia (A)" => Ia_v, "p (W)" => round.(p_v, digits=1),
		"δp_vel (W)" => round.(δp_vel, digits=2), "δp_res (W)" => round.(δp_res, digits=2),
		"δp_tot (W)" => round.(δp_tot, digits=2), "δp/p (%)" => round.(100 .* δp_tot ./ p_v, digits=2))
end

# ╔═╡ d45c0b0e-d001-4b96-9547-06536dc7c60b
begin
	scatter(U_v, p_v, xerror = U_v .* δn/1500, yerror = δp_tot, xrange=[0,250], yrange=[0,400],
		label="\$p_{mec+Fe}\$ com barras de incerteza (k = $(k_vel))", xlabel="\$U\$, (V)", ylabel="\$p_{mec+Fe}\$, (W)", legend=:bottomright)
	plot!(ΔU, p_curve, lw=2, label="extrapolação")
	plot!(p_fit.x, p_fit.y, lw=2, label="linha de tendência")
end

# ╔═╡ 5ee3e7e0-54f3-44c7-939f-bbca1ebf191c
md"""
**Efeito em $p_{mec}$.** Como a velocidade de cada ponto não é conhecida, não é possível corrigir ponto a ponto. Majora-se o efeito repetindo o ajuste e a extrapolação com todos os pontos referidos a 1500 rpm como se tivessem sido obtidos a 1490 rpm e, depois, a 1510 rpm (desvio sistemático, o caso mais desfavorável), para $k = 1$ e para o $k$ seleccionado:
"""

# ╔═╡ 69e5a800-11f7-4089-b5ef-02800ede04b9
casos_pmec = let
	res = DataFrame(n_rpm = Float64[], k = Float64[], p_mec_W = Float64[])
	for nn in (1490.0, 1510.0), kk in (1.0, k_vel)
		Uc = (U_v .- Rᵢ .* Ia_v) .* (1500/nn) .+ Rᵢ .* Ia_v   # tensão referida a 1500 rpm
		pc = p_v .* (1500/nn)^kk                            # perdas referidas a 1500 rpm
		fc = fitexp(Uc, pc, n=1)
		push!(res, (nn, kk, round(fc(0.0), digits=1)))
	end
	res
end

# ╔═╡ 90ceed72-7135-4bcf-a84c-2d0becba87dc
Δpᵐᵉᶜ_max = maximum(abs.(casos_pmec.p_mec_W .- pᵐᵉᶜ))   # W

# ╔═╡ 1e001bd3-4b56-4cc3-9520-8abd80f1678e
begin
	md"""
Desvio máximo de ``p_{mec}`` face ao valor nominal ( $(pmec_r) W): **± $(dpmec_r) W** (± $(dpmec_pct_r) %).

Conclusões desta análise:
- Com ``\delta n = \pm 10`` rpm o erro em cada ponto (≈ 1 % para ``k=2``) é da mesma ordem do erro de resolução da tensão (1 V em 95–216 V); nenhum dos dois altera a forma da curva.
- Um desvio que mude de ponto para ponto (o que de facto aconteceu) tende a compensar-se no ajuste; o cálculo acima, com desvio igual em todos os pontos, é um majorante.
- O erro relevante é o do **ponto a 1274,9 rpm** (−15 %): referido a 1500 rpm, as perdas variam entre +18 % (``k=1``) e +38 % (``k=2``). Por isso foi excluído do ajuste. A exclusão encurta o intervalo de tensões ensaiado (95 V em vez de 79 V) e aumenta a distância de extrapolação até ``U = 0``, que passa a ser a principal fonte de incerteza de ``p_{mec}`` (depende da forma exponencial escolhida para a linha de tendência).
- Como ``J \propto p_{mec}`` (secção 4.2), o erro relativo de ``p_{mec}`` passa integralmente para ``J``, ``K_d`` e ``K_e``.
"""
end

# ╔═╡ 3fbd3f6e-6a41-4218-9eef-2f83a15f2a58


# ╔═╡ e8d9674b-2805-49f9-ad69-8c53e43a6788
md"""
## 4.2 -- Determinação dos parâmetros mecânicos
"""

# ╔═╡ 7973d2bd-9da2-4207-a312-05c96821ffaf
md"""
Equação mecânica do motor no ensaio de desaceleração (induzido desligado, binário desenvolvido e de carga nulos):

$$0 = J\,\frac{d\omega}{dt} + K_d\,\omega + K_e \qquad\Longleftrightarrow\qquad \frac{d\omega}{dt} = -\frac{K_d}{J}\,\omega - \frac{K_e}{J}$$

cuja solução é o modelo teórico:

$$\omega(t) = \left(\omega_0 + \dfrac{K_e}{K_d}\right) e^{-\frac{K_d}{J}t} - \dfrac{K_e}{K_d}$$

**Método usado.** A equação diferencial é linear em $\omega$: a regressão linear de $d\omega/dt$ (derivada numérica do registo) em função de $\omega$ dá directamente $K_d/J$ (declive) e $K_e/J$ (ordenada na origem), usando toda a curva e não apenas dois pontos. Falta uma terceira equação, que vem do regime permanente a 1500 rpm:

$$\frac{P_{ref}}{\omega_{ref}} = T_p = K_d\,\omega_{ref} + K_e \qquad\Rightarrow\qquad J = \frac{P_{ref}}{\omega_{ref}\left(\frac{K_d}{J}\,\omega_{ref} + \frac{K_e}{J}\right)}$$
"""

# ╔═╡ 01fe3772-a1f1-427f-889e-cdd3e6798b4c
tb_d, nb_d = let
	N = 1000                               # médias de 1000 amostras (30 ms)
	tt = collect(tempo); vv = collect(CH1_Mcc)
	nbk = length(tt) ÷ N
	tm = vec(sum(reshape(tt[1:nbk*N], N, nbk), dims=1)) ./ N
	vm = vec(sum(reshape(vv[1:nbk*N], N, nbk), dims=1)) ./ N
	tm, vm ./ (Volt_probe*Osc_X) ./ Tacho_gain   # tempo (s), velocidade (rpm)
end;

# ╔═╡ 7c6f3ea5-daac-44db-8f50-8209fec6abf7
k_ini, n₀_med, k_fim = let
	nref = sum(nb_d[1:50]) / 50
	k0 = findfirst(nb_d .< nref - 15)      # primeiro bloco claramente abaixo da velocidade inicial
	n0 = sum(nb_d[1:k0-1]) / (k0-1)        # velocidade antes de desligar, rpm
	kf = findlast(nb_d .> 100)             # fim do troço usado (n > 100 rpm)
	k0, n0, kf
end

# ╔═╡ e4972e77-9ab8-4e9f-9f74-2c97e93d5da0
KdJ, KeJ = let
	ωb = nb_d .* (2π/60)
	ks = (k_ini+5):(k_fim-5)
	x = ωb[ks]
	y = [(ωb[k+5] - ωb[k-5]) / (tb_d[k+5] - tb_d[k-5]) for k in ks]   # dω/dt, rad/s²
	m = length(x)
	a = (m*sum(x .* y) - sum(x)*sum(y)) / (m*sum(x.^2) - sum(x)^2)
	b = (sum(y) - a*sum(x)) / m
	-a, -b                                  # Kd/J (1/s), Ke/J (rad/s²)
end

# ╔═╡ 0fa7d657-25b4-486a-ab40-540b3fc2dca8
md"""
Perdas de referência ``P_{ref}`` para a terceira equação: $(@bind P_ref_sel Select(["mec" => "p_mec (abordagem do guia)", "mecFe" => "p_(mec+Fe) com excitação máxima (1.º ponto do ensaio em vazio)"]))

!!! note "Qual a perda de referência?"
	Durante a desaceleração a excitação manteve-se ligada (só se desligou o induzido), pelo que o rotor continua a rodar num campo máximo e as perdas no ferro também travam o motor. Em rigor, a potência que trava o rotor a 1500 rpm é ``p_{mec+Fe}`` com excitação máxima, e não apenas ``p_{mec}``. Com ``p_{mec}`` (guia) obtém-se um ``J`` menor. As duas opções ficam disponíveis para comparação.
"""

# ╔═╡ 53e373f3-1cfd-49c5-ad0c-409c1e9bb6f1
time = 0.0:1e-3:26.0; 		# simulation time range

# ╔═╡ 580feaab-480a-40ee-871c-fa6fd8d66e7b
ω₀ = n₀_med*2π/60;  			# velocidade inicial medida, rad/s

# ╔═╡ 18c70d80-e5a1-4723-a5c4-abedb813a1bd
ω = (ω₀ + Ke/Kd ) * exp.(-(Kd/J)*time) .- (Ke/Kd) 		# speed, rad/s

# ╔═╡ d297b3cc-bcf8-4ee3-8932-6a5a071a3830
n = ω * 60/(2*π) 										# speed, rpm

# ╔═╡ 029b40b9-dbec-4123-88c1-2eb34e842a79


# ╔═╡ d9c5c3b6-1879-4dd5-b4c0-6ba182883577
begin
	ω_ref = 1500*2π/60
	P_ref = P_ref_sel == "mec" ? pᵐᵉᶜ : pₗₒₛₛₑₛ[1]
	Tₚ = P_ref/ω_ref                                 # binário de perdas, Nm
	J  = P_ref/(ω_ref*(KdJ*ω_ref + KeJ))             # kg·m²
	Kd = KdJ*J                                       # Nm/(rad/s)
	Ke = KeJ*J                                       # Nm
	(J = J, Kd = Kd, Ke = Ke, Tₚ = Tₚ)
end

# ╔═╡ 65dcacbc-877a-44d2-9f58-cd5e8ad7bfdf
md"""
``\textbf{Parâmetros mecânicos}`` (com ``P_{ref}`` = $(round(P_ref, digits=1)) W)

| ``J\,, \;\rm{kg·m^2}`` | ``K_d\,, \;\rm{Nm}/\rm{rad·s}^{-1}`` | ``K_e\,, \;\rm{Nm}`` | ``T_p\,, \;\rm{Nm}`` |
|:--:|:--:|:--:|:--:|
| $(round(J, digits=4)) | $(round(Kd, sigdigits=4)) | $(round(Ke, digits=4)) | $(Tp_ref_r) |
"""

# ╔═╡ fda4d4b4-c824-4f27-81e8-80f323643be9
t_ini_d = let
	dωdt0 = KdJ*ω₀ + KeJ
	tb_d[k_ini] - (15*2π/60)/dωdt0     # instante em que se desligou o induzido, s
end

# ╔═╡ 3df35126-dd23-47de-9f81-e3122556e9af
begin
	plot(tb_d .- t_ini_d, nb_d, ylabel="Velocidade (rpm)", xlabel="Tempo (s)", label="osciloscópio (médias de 30 ms)", xlims=(-2, 26))
	plot!(time, max.(n, 0), lw=2, ls=:dash, label="modelo teórico")
end

# ╔═╡ 4e5e555e-f605-4f00-9d8d-c408ba30788d
begin
	n_lim = 20.0                                 # rpm, limiar acima do ruído
	ω_lim = n_lim*2π/60
	t_lim_mod = (J/Kd)*log((ω₀ + Ke/Kd)/(ω_lim + Ke/Kd))
	t_lim_med = tb_d[findlast(nb_d .> n_lim)] - t_ini_d
	t_par_mod = (J/Kd)*log(1 + Kd*ω₀/Ke)
	md"""
**Validação.** Tempo até n = $(Int(n_lim)) rpm: medido $(round(t_lim_med, digits=2)) s, modelo $(round(t_lim_mod, digits=2)) s. Tempo de paragem previsto pelo modelo: $(round(t_par_mod, digits=2)) s. Os parâmetros ``(J, K_d, K_e)`` só fixam a forma da curva através de ``K_d/J`` e ``K_e/J``; o valor absoluto de ``J`` depende de ``P_{ref}``, que a curva de desaceleração sozinha não determina.
"""
end

# ╔═╡ 49278511-23c7-4e87-bf50-5c2d11a2f72e
md"""
**Verificação pelo método dos três pontos** (notebook [DecelerationTest](https://ricardo-luis.github.io/me-2/DecelerationTest.html)): declive no primeiro segundo da desaceleração, declive no troço final (100 a 400 rpm) e regime permanente a 1500 rpm,

$$\begin{cases} 0 = J\,a_1 + K_d\,\bar\omega_1 + K_e \\ 0 = J\,a_2 + K_d\,\bar\omega_2 + K_e \\ P_{ref}/\omega_{ref} = K_d\,\omega_{ref} + K_e \end{cases}$$
"""

# ╔═╡ 58876ae8-b3c9-4579-b3bd-00ea283c3c25
x3 = let
	ωb = nb_d .* (2π/60)
	t_rel = tb_d .- t_ini_d
	i1 = findall((t_rel .> 0) .& (t_rel .< 1.0))
	i2 = findall((t_rel .> 1.0) .& (nb_d .> 100) .& (nb_d .< 400))
	declive(xs, ys) = (length(xs)*sum(xs .* ys) - sum(xs)*sum(ys)) / (length(xs)*sum(xs.^2) - sum(xs)^2)
	a1 = declive(t_rel[i1], ωb[i1]); a2 = declive(t_rel[i2], ωb[i2])
	ω1 = sum(ωb[i1])/length(i1);     ω2 = sum(ωb[i2])/length(i2)
	A = [a1 ω1 1; a2 ω2 1; 0 ω_ref 1]
	b = [0, 0, P_ref/ω_ref]
	A \ b
end

# ╔═╡ f7707c3f-e8c9-4a4a-ae87-990575e24f76
md"""
Três pontos: ``J`` = $(round(x3[1], digits=4)) kg·m², ``K_d`` = $(round(x3[2], sigdigits=4)) Nm/(rad/s), ``K_e`` = $(round(x3[3], digits=4)) Nm, contra ``J`` = $(round(J, digits=4)), ``K_d`` = $(round(Kd, sigdigits=4)), ``K_e`` = $(round(Ke, digits=4)) pela regressão. A regressão usa a curva inteira e é menos sensível ao ruído do que dois declives locais.

**Incerteza.** ``J``, ``K_d`` e ``K_e`` são proporcionais a ``P_{ref}``: com ``P_{ref} = p_{mec}`` herdam o erro relativo de ± $(dpmec_pct_r) % da secção 4.1.4, a que se soma a incerteza da extrapolação. Um erro de escala ``s`` na conversão tensão → velocidade (factor de sonda, constante do taquímetro) afecta ``\omega_0`` e ``d\omega/dt`` por igual e propaga-se como ``J \propto 1/s^2``.
"""

# ╔═╡ 7276a59b-8d1e-4cd5-9aaa-827688769bdd


# ╔═╡ 6af3525f-4738-453d-99ab-e492fc015315
md"""
## 4.3 -- Curto-circuito 3~ do alternador
"""

# ╔═╡ cc784ba6-ab5a-4e5d-941b-6eab7a802573
md"""
O regime dinâmico da corrente de curto-circuito de um alternador síncrono é caracterizado por duas parcelas: uma parcela de corrente alternada (CA) e outra parcela de corrente contínua (CC).
"""

# ╔═╡ eb99b716-1cee-456f-ba52-90e259325870


# ╔═╡ 744f81be-d3d2-4de4-904d-b68f3c66348f
md"""
### 4.3.1 -- Componente CA
"""

# ╔═╡ d0aa166a-3483-4a00-baa0-d1851ad5b9e0
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
o modelo matemático aproximado da evolução temporal da componente CA da corrente de curto-circuito de uma das fases para o alternador de polos salientes com barras amortecedoras vem dado por:
"""
	
	elseif bancada=="B#2" || bancada=="B#3"
		
		md"""
o modelo matemático aproximado da evolução temporal da componente CA da corrente de curto-circuito de uma das fases para o alternador de polos salientes sem barras amortecedoras vem dado por:
"""
	end
end

# ╔═╡ e8d4090a-d1a4-44e8-ba05-a71bac47b128
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
$$i_k^{\text{ac}}(t) = \sqrt{2} E_0 \left[ \left( \frac{1}{X_d''} - \frac{1}{X_d'} \right) e^{-\frac{t}{T_d''}} + \left( \frac{1}{X_d'} - \frac{1}{X_d} \right) e^{-\frac{t}{T_d'}} + \frac{1}{X_d} \right] \sin\left( \omega t + \alpha + \varphi + \theta_k \right)$$
"""
		
	elseif bancada=="B#2" || bancada=="B#3"
				md"""
$$i_k^{\text{ac}}(t) = \sqrt{2} E_0 \left[ \left( \frac{1}{X_d'} - \frac{1}{X_d} \right) e^{-\frac{t}{T_d'}} + \frac{1}{X_d} \right] \sin\left( \omega t + \alpha + \varphi + \theta_k \right)$$
"""
	end
end

# ╔═╡ 09ed7123-dceb-451c-8007-f3fef2ae71b9
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
Expandindo a expressão anterior verificam-se as parcelas dos períodos: subtransitório, transitório e estacionário. Sendo que apenas as máquinas síncronas com barras amortecedoras têm período subtransitório caracterizado pelos parâmetros: $(X_d''\;;\; T_d'')$. 
"""
	
	elseif bancada=="B#2" || bancada=="B#3"
				md"""
Expandindo a expressão anterior verificam-se as parcelas dos períodos transitório e estacionário. Sendo que apenas as máquinas síncronas com barras amortecedoras têm período subtransitório caracterizado pelos parâmetros: $(X_d''\;;\; T_d'')$. 
"""
	end
end

# ╔═╡ b76a8e9f-6c36-428b-9026-4c3418c22661
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
$$i_k^{\text{ac}}(t) = \underbrace{\left(\frac{\sqrt{2} E_0}{X_d''} - \frac{\sqrt{2} E_0}{X_d'}\right) e^{-\frac{t}{T_d''}} \sin\left(\omega t + \alpha + \varphi + \theta_k\right)}_{\textbf{período subtransitório}} \: + \: \underbrace{\left(\frac{\sqrt{2} E_0}{X_d'} - \frac{\sqrt{2} E_0}{X_d}\right) e^{-\frac{t}{T_d'}} \sin\left(\omega t + \alpha + \varphi + \theta_k\right)}_{\textbf{período transitório}} \: + \: \underbrace{\frac{\sqrt{2} E_0}{X_d} \sin\left(\omega t + \alpha + \varphi + \theta_k\right)}_{\textbf{período estacionário}}$$
"""

		elseif bancada=="B#2" || bancada=="B#3"

		md"""
$$i_k^{\text{ac}}(t) = \underbrace{\left(\frac{\sqrt{2} E_0}{X_d'} - \frac{\sqrt{2} E_0}{X_d}\right) e^{-\frac{t}{T_d'}} \sin\left(\omega t + \alpha + \varphi + \theta_k\right)}_{\textbf{período transitório}} \: + \: \underbrace{\frac{\sqrt{2} E_0}{X_d} \sin\left(\omega t + \alpha + \varphi + \theta_k\right)}_{\textbf{período estacionário}}$$
"""
	end
end

# ╔═╡ d744b733-4a46-4205-ba52-729a77287f5a
md"""
Computacionalmente, vem:
"""

# ╔═╡ 23d66072-6000-4e23-85e1-546310bdff73
t = 0.0:0.0001:0.45;

# ╔═╡ 89bbcfcb-cd64-430c-a27c-d9196bd6a89f
E₀=400/√3; f=50;

# ╔═╡ bbdb5d36-f03f-4209-883a-caaac0c23b36
md"""
**Frequência variável durante o ensaio.** O intervalo entre passagens por zero mostra que a frequência da corrente **não** se manteve em 50 Hz: o binário de travagem do curto-circuito fez cair a velocidade do grupo motor CC–alternador, que depois recuperou. Como $E_0 \propto \omega$ e $X \propto \omega$, a amplitude da corrente pouco depende da velocidade (desprezando $R_a$), mas a fase sim. Por isso o modelo usa a fase eléctrica obtida a partir da frequência medida, $\theta_e(t) = 2\pi\int_0^t f(\tau)\,d\tau$, em vez de $\omega t$ com $f$ = 50 Hz.
"""

# ╔═╡ b3acc976-fe5c-4e09-a576-b27e4e8f0f3d
t_fmed, f_med, ts_zc, ys_zc = let
	ts = data_osc_SC[1:100:end, 1]
	ys0 = (data_osc_SC[1:100:end, 2] .- offset_CH1) ./ clamp_G
	nma = 9; h = nma ÷ 2                      # média móvel de 9 amostras (0,45 ms)
	ys = copy(ys0)
	for k in (1+h):(length(ys0)-h)
		ys[k] = sum(@view ys0[k-h:k+h]) / nma
	end
	tup = Float64[]
	for k in 1:length(ys)-1
		if ys[k] < 0 <= ys[k+1] && ts[k] > 0
			tz = ts[k] - ys[k]*(ts[k+1]-ts[k])/(ys[k+1]-ys[k])
			if isempty(tup) || tz - tup[end] > 0.012
				push!(tup, tz)
			end
		end
	end
	(tup[1:end-1] .+ tup[2:end]) ./ 2, 1 ./ diff(tup), ts, ys
end;

# ╔═╡ 485ec6b2-427f-4360-bafc-3c986ce7d125
plot(t_fmed .+ Δt_SC, f_med, marker=:circle, xlabel="Tempo (s)", ylabel="Frequência (Hz)", label="frequência medida (passagens por zero ascendentes)", ylims=(35, 52), legend=:bottomright)

# ╔═╡ 38e6bca3-4f50-4c98-be16-509268a030f2
function interp_lin(x, xs, ys)
	x <= xs[1] && return ys[1]
	x >= xs[end] && return ys[end]
	j = searchsortedlast(xs, x)
	return ys[j] + (ys[j+1] - ys[j])*(x - xs[j])/(xs[j+1] - xs[j])
end

# ╔═╡ c86c9136-742d-4d5e-b83f-51393f546c45
θₑ = let
	fg = [interp_lin(τ - Δt_SC, t_fmed, f_med) for τ in t]
	th = zeros(length(t))
	for k in 2:length(t)
		th[k] = th[k-1] + π*(fg[k] + fg[k-1])*(t[k] - t[k-1])   # 2π·(média de f)·Δt
	end
	th
end;

# ╔═╡ 14eeae09-0570-4fb5-a320-cbf8dca52f4b
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		iᵃᶜ = √2*E₀*((1/Xd2-1/Xd1)*exp.(-t/Td2) .+ (1/Xd1-1/Xd)*exp.(-t/Td1) .+ 1/Xd).*sin.(θₑ .+ deg2rad(α) .- π/2 .+ θ)

	elseif bancada=="B#2" || bancada=="B#3"

		iᵃᶜ = √2*E₀*((1/Xd1-1/Xd)*exp.(-t/Td1) .+ 1/Xd).*sin.(θₑ .+ deg2rad(α) .- π/2 .+ θ)

	end
end

# ╔═╡ 771d170b-a71c-44ae-980b-101f9dca5bc4


# ╔═╡ 1b43458f-e1a0-4f6b-aee5-bb845e678831
md"""
### 4.3.2 -- Componente CC
"""

# ╔═╡ 2ddd9860-3743-4289-abbc-4441f2e65d76
md"""
A evolução temporal da componente CC da corrente de curto-circuito, com o sinal que garante $i_k(0) = i_k^{ac}(0) + i_k^{dc}(0) = 0$ (continuidade do fluxo ligado ao enrolamento do estator), vem dada por:
"""

# ╔═╡ 42a5e605-cfe0-4fea-88a3-947b415b916b
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"
		md"""
$i_k^{\text{dc}}(t) = -\sqrt{2} \frac{E_0}{X_d''}
\sin\left( \alpha + \varphi + \theta_k \right) e^{-\frac{t}{T_a}}$
"""
	elseif bancada=="B#2" || bancada=="B#3"
		md"""
$i_k^{\text{dc}}(t) = -\sqrt{2} \frac{E_0}{X_d'}
\sin\left( \alpha + \varphi + \theta_k \right) e^{-\frac{t}{T_a}}$

**Nota:** no *notebook* base o termo surge com sinal positivo. Com o sinal positivo a corrente total não é nula em $t=0$, contra a condição inicial do alternador em vazio; usou-se aqui o sinal negativo.
"""
	end
end

# ╔═╡ a275790e-6310-4151-a6db-f67c79b94766
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		iᵈᶜ = -√2*(E₀/Xd2)*sin(deg2rad(α) - π/2 + θ) .* exp.(-t/Tₐ)

	elseif bancada=="B#2" || bancada=="B#3"

		iᵈᶜ = -√2*(E₀/Xd1)*sin(deg2rad(α) - π/2 + θ) .* exp.(-t/Tₐ)

	end
end

# ╔═╡ aed0bfbc-f8e9-466c-a0cb-2ed38f0e6af5


# ╔═╡ 73f98aff-0780-446a-a1bf-9c275a6dd0e6
md"""
### 4.3.3 -- Modelo teórico
"""

# ╔═╡ e55c00d3-cf2c-49ff-a9af-1d22d5b16c09
md"""
O modelo teórico que permite a simulação do curto-circuito trifásico de um alternador em vazio $i_k(t)$, vem dado pela soma das componentes CA e CC:

$i_k(t) = i_k^{\text{ac}}(t) + i_k^{\text{dc}}(t)$
"""

# ╔═╡ c36c0a70-4159-4b96-8d81-463fd0a214cc
i = iᵃᶜ + iᵈᶜ

# ╔═╡ ed0de60c-de58-4f40-89dd-77e100854325


# ╔═╡ a7340aeb-76bc-4819-9cbb-24547d29a3bf
md"""
### 4.3.4 -- 💻 Determinação das reactâncias e constantes de tempo
"""

# ╔═╡ 5d0d7d02-4695-4cb6-93f6-8aa57e2e2b88
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""

| $\qquad$ Reactâncias síncronas $(\Omega)\qquad$ | $\qquad$ Constantes de tempo $(\rm{s})\qquad$ | 
|:---|:---|
| $$\quad X_d^{''}$$ $(@bind Xd2 Slider(0.1:0.01:100.0; default=2.7, show_value=true)) | $$\quad T_d^{''}$$ $(@bind Td2 Slider(1e-5:1e-4:1e-1; default=20e-3, show_value=true)) |
| $$\quad X_d^{'}$$ $(@bind Xd1 Slider(0.1:0.01:40.0; default=3.49, show_value=true))| $$\quad T_d^{'}$$ $(@bind Td1 Slider(1e-4:1e-4:10e-1; default=0.05, show_value=true)) | 
| $$\quad X_d$$ $(@bind Xd Slider(1:0.1:350.0; default=19, show_value=true)) | $$\quad T_a$$ $(@bind Tₐ Slider(1e-4:0.1e-3:20e-1; default=0.1e-3, show_value=true)) |

| | |
|:---:|:---:|
| fase, $$\theta =$$ $(@bind θ Select([0 => "fase 1: 0°", -2π/3 => "fase 2: -120°", 2π/3 => "fase 3: +120°"])) $$\degree$$ | $$\quad$$ **ângulo de falha**, $$\alpha (\degree)=$$ $(@bind α Slider(-360:0.1:360.0, default=-89, show_value=true)) |

"""

	elseif bancada=="B#2" || bancada=="B#3"

				md"""

| $\qquad$ Reactâncias síncronas $(\Omega)\qquad$ | $\qquad$ Constantes de tempo $(\rm{s})\qquad$ | 
|:---|:---|
| $$\quad X_d^{'}$$ $(@bind Xd1 Slider(0.1:0.01:40.0; default=1.36, show_value=true))| $$\quad T_d^{'}$$ $(@bind Td1 Slider(1e-4:1e-4:10e-1; default=0.0163, show_value=true)) | 
| $$\quad X_d$$ $(@bind Xd Slider(1:0.1:350.0; default=24.2, show_value=true)) | $$\quad T_a$$ $(@bind Tₐ Slider(1e-4:0.1e-3:10e-1; default=0.0051, show_value=true)) |

| | |
|:---:|:---:|
| fase, $$\theta =$$ $(@bind θ Select([0 => "fase 1: 0°", -2π/3 => "fase 2: -120°", 2π/3 => "fase 3: +120°"])) $$\degree$$ | $$\quad$$ **ângulo de falha**, $$\alpha (\degree)=$$ $(@bind α Slider(-360:0.1:360.0, default=130.0, show_value=true)) |

"""
		
	end
end

# ╔═╡ bfda3c96-d675-41d0-af67-f49b8644c55f
md"""
Valores iniciais dos cursores obtidos por **mínimos quadrados** (ajuste do modelo à corrente medida de 0 a 450 ms, com a fase $\theta_e(t)$ medida, feito como verificação auxiliar em Python/SciPy). Podem ser reajustados manualmente; o erro quadrático médio abaixo quantifica a qualidade do ajuste.
"""

# ╔═╡ 294e716b-31a0-4c27-8d9f-b1fe16c8debd
begin
	plot(t_SC .+ Δt_SC, i₁, xaxis=[-0.05,0.46], yaxis=[-120, 120],
		 				  ylabel="Corrente estator (A)", xlabel="Tempo (s)", label="Osciloscópio")
	plot!(t, i, label="Modelo teórico")
end

# ╔═╡ c0ed4c99-8a43-4d66-a0ba-e6748f019270
erro_rms_SC = let
	tm = t_SC .+ Δt_SC
	m = (tm .>= 0) .& (tm .<= last(t))
	imod = [interp_lin(τ, t, i) for τ in tm[m]]
	sqrt(sum((imod .- i₁[m]).^2) / count(m))
end

# ╔═╡ 8ecbc49d-d122-494d-b439-7db62a93ca2c
md"""
Erro quadrático médio entre modelo e medição (0–450 ms): **$(round(erro_rms_SC, digits=2)) A**.
"""

# ╔═╡ 8189ee1f-9733-4e5c-a02e-dbe8688046ec
md"""
#### Análise da envolvente

Verificação independente do ajuste: em cada meio-ciclo toma-se o pico da corrente; a amplitude da componente CA é a média dos módulos de dois picos consecutivos. A amplitude em regime permanente obtém-se de $t > 0{,}3$ s e $T_d'$, $I'$ da recta de $\ln\left(A - I\right)$ nos primeiros 50 ms.
"""

# ╔═╡ b61de627-cf45-4599-89cc-20dfa9371145
t_pk, i_pk = let
	zc = Float64[]
	for k in 1:length(ys_zc)-1
		if sign(ys_zc[k]) != sign(ys_zc[k+1]) && ts_zc[k] > 0
			if isempty(zc) || ts_zc[k] - zc[end] > 0.006
				push!(zc, ts_zc[k])
			end
		end
	end
	edges = vcat(0.0, zc)
	tp = Float64[]; ip = Float64[]
	for j in 1:length(edges)-1
		idx = findall((ts_zc .>= edges[j]) .& (ts_zc .< edges[j+1]))
		isempty(idx) && continue
		jm = idx[argmax(abs.(ys_zc[idx]))]
		push!(tp, ts_zc[jm]); push!(ip, ys_zc[jm])
	end
	tp, ip
end;

# ╔═╡ 8975789d-04d9-48aa-9030-361d07cc2df1
begin
	A_env = (abs.(i_pk[1:end-1]) .+ abs.(i_pk[2:end])) ./ 2
	t_env = (t_pk[1:end-1] .+ t_pk[2:end]) ./ 2 .+ Δt_SC
	I_env_perm = sum(A_env[t_env .> 0.30]) / count(t_env .> 0.30)
	Xd_env = √2*E₀/I_env_perm
end;

# ╔═╡ aed70038-9b95-43aa-8a82-2821bbadddb7
Td1_env, I1_env = let
	m = (t_env .< 0.05) .& (A_env .> I_env_perm)
	x = t_env[m]; y = log.(A_env[m] .- I_env_perm)
	nn = length(x)
	a = (nn*sum(x .* y) - sum(x)*sum(y)) / (nn*sum(x.^2) - sum(x)^2)
	b = (sum(y) - a*sum(x)) / nn
	-1/a, exp(b) + I_env_perm
end

# ╔═╡ 8f5fa930-87ea-4dc2-b916-fb82bd36f7b9
env_mod = let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"
		√2*E₀*((1/Xd2-1/Xd1)*exp.(-t/Td2) .+ (1/Xd1-1/Xd)*exp.(-t/Td1) .+ 1/Xd)
	else
		√2*E₀*((1/Xd1-1/Xd)*exp.(-t/Td1) .+ 1/Xd)
	end
end;

# ╔═╡ a923dd7a-a977-46f1-aa57-330d6625b96a
begin
	pa = scatter(t_env, A_env, label="amplitude CA medida", xlabel="Tempo (s)", ylabel="Amplitude (A)")
	plot!(pa, t, env_mod, lw=2, label="envolvente do modelo")
	hline!(pa, [I_env_perm], ls=:dash, label="I (t > 0,3 s)")
	mk = (A_env .- I_env_perm) .> 0.5
	pb = scatter(t_env[mk], A_env[mk] .- I_env_perm, yscale=:log10, label="A − I", xlabel="Tempo (s)", ylims=(0.3, 400), xlims=(0, 0.15))
	tt_ = 0:0.001:0.15
	plot!(pb, tt_, (I1_env - I_env_perm) .* exp.(-tt_ ./ Td1_env), lw=2, label="recta (t < 50 ms)")
	plot(pa, pb, layout=(1, 2), size=(700, 320))
end

# ╔═╡ c493bb59-b277-4f45-8b1a-8905d3cef7dd
md"""
Pela envolvente: ``I`` = $(round(I_env_perm, digits=1)) A → ``X_d`` = $(round(Xd_env, digits=1)) Ω; ``I'`` = $(round(I1_env, digits=0)) A → ``X_d'`` = $(Xd1_env_r) Ω; ``T_d'`` = $(round(1000*Td1_env, digits=1)) ms. Valores do ajuste: ``X_d`` = $(Xd) Ω, ``X_d'`` = $(Xd1) Ω, ``T_d'`` = $(round(1000*Td1, digits=1)) ms.

O ``X_d`` do ajuste é maior porque o ajuste tenta acompanhar a zona de 40–100 ms, em que a amplitude desce abaixo do valor final (ver 4.3.6); o valor da envolvente em ``t > 0{,}3`` s é a melhor estimativa de ``X_d``.
"""

# ╔═╡ bc17b1d4-3fef-4e50-9527-74497fd925a7


# ╔═╡ a477ab78-ce11-4ce5-85b5-df7b18c48e92
md"""
### 4.3.5 -- Correntes de curto-circuito
"""

# ╔═╡ 277aa9c5-b50d-45e8-9a1f-309d0190b9cc
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
Obtenção das correntes máximas $I'', I', I$: 

$I'' = \frac{\sqrt2E_0}{X''_d} \qquad;\qquad I' = \frac{\sqrt2E_0}{X'_d} \qquad;\qquad
I = \frac{\sqrt2E_0}{X_d}$
"""

	elseif bancada=="B#2" || bancada=="B#3"
		
		md"""
Obtenção das correntes máximas $I', I$: 

$I' = \frac{\sqrt2E_0}{X'_d} \qquad;\qquad I = \frac{\sqrt2E_0}{X_d}$
"""

	end
end		

# ╔═╡ 1d75ef50-fe83-4850-ac2b-744c50a895db
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		Markdown.MD(Markdown.LaTeX("""
\\left\\{\\begin{matrix}
I = $(I) \\text{ A}\\\\
I' = $(I′) \\text{ A}\\\\
I'' = $(I′′) \\text{ A}
\\end{matrix}\\right.
"""))
	
	elseif bancada=="B#2" || bancada=="B#3"	

		Markdown.MD(Markdown.LaTeX("""
\\left\\{\\begin{matrix}
I = $(I) \\text{ A}\\\\
I' = $(I′) \\text{ A}
\\end{matrix}\\right.
"""))
	end
end

# ╔═╡ cacc04e1-05ea-4537-bdba-76375f000277
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		I = √2*E₀/Xd
		I = round(I, digits=1)
		I′ = √2*E₀/Xd1 					# ′  \prime + tab
		I′ = round(I′, digits=1)
		I′′ = √2*E₀/Xd2
		I′′ = round(I′′, digits=1)

		
	elseif bancada=="B#2" || bancada=="B#3"

		I = √2*E₀/Xd
		I = round(I, digits=1)
		I′ = √2*E₀/Xd1 					# ′  \prime + tab
		I′ = round(I′, digits=1)

	end
end;

# ╔═╡ 9f3eeac5-f02d-463f-9fbc-00302801f46c
md"""
Corrente máxima da componente CC que pode ocorrer no curto-circuito em qualquer das fases, $$i_k^{dc_{max}}(t=0)$$:
"""

# ╔═╡ 14d0ea61-fe70-4063-930e-99ff46f843aa
md"""
$I_{cc}^{dc_{máx}} = i_k^{dc_{max}}(t=0) = \left\{\begin{aligned}
\sqrt{2} \frac{E_0}{X_d''} \quad \text{(com barras amortecedoras)}\\
\\
\sqrt{2} \frac{E_0}{X_d'} \quad \text{(sem barras amortecedoras)}\\
\end{aligned}\right.$

"""

# ╔═╡ fae453e2-3f9d-4fdc-9cea-d490276b9f5c
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		Iᵈᶜₘₐₓ = √2 * E₀ / Xd2
		Iᵈᶜₘₐₓ =round(Iᵈᶜₘₐₓ, digits=0)

		
	elseif bancada=="B#2" || bancada=="B#3"

		Iᵈᶜₘₐₓ = √2 * E₀ / Xd1
		Iᵈᶜₘₐₓ =round(Iᵈᶜₘₐₓ, digits=0)
		
	end
end

# ╔═╡ b2b7c86b-7f28-430a-9bf6-25547be992a7
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"
		
		md"""
O que significa que a corrente máxima que pode ocorrer numa das fases no início do curto-circuito trifásico do alternador é o dobro da corrente máxima da componente subtransitória:

$I_{cc}^{máx} = I'' +I_{cc}^{dc_{máx}}$
"""

	elseif bancada=="B#2" || bancada=="B#3"

		md"""
O que significa que a corrente máxima que pode ocorrer numa das fases no início do curto-circuito trifásico do alternador é o dobro da corrente máxima da componente transitória:

$I_{cc}^{máx} = I' +I_{cc}^{dc_{máx}}$
"""
	end
end

# ╔═╡ 82c1132a-3845-4b1c-9bff-eaed8d7082d8
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"
		
		Iccₘₐₓ = I′′ + Iᵈᶜₘₐₓ

				
	elseif bancada=="B#2" || bancada=="B#3"

		Iccₘₐₓ = I′ + Iᵈᶜₘₐₓ

	end
end

# ╔═╡ 6ae58e9e-55fe-4f9c-9596-a1a857808123
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"
		md"""
O valor eficaz (máximo) que pode ocorrer no curto-circuito trifásico do alternador tem em conta as duas componentes CA e CC, vem dado por:

$I_{cc}^{rms} = \sqrt{(I'')^2 + (I_{cc}^{dc_{máx}})^2}$
"""

	elseif bancada=="B#2" || bancada=="B#3"
		md"""
O valor eficaz (máximo) que pode ocorrer no curto-circuito trifásico do alternador tem em conta as duas componentes CA e CC, vem dado por:

$I_{cc}^{rms} = \sqrt{(I')^2 + (I_{cc}^{dc_{máx}})^2}$
"""
	end
end

# ╔═╡ 80a1c3e7-a9cd-4723-b354-5c0fea438f13
begin
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		Iccʳᵐˢ = √(I′′^2 + Iᵈᶜₘₐₓ^2)
		Iccʳᵐˢ = round(Iccʳᵐˢ, digits=0)

		
	elseif bancada=="B#2" || bancada=="B#3"

		Iccʳᵐˢ = √(I′^2 + Iᵈᶜₘₐₓ^2)
		Iccʳᵐˢ = round(Iccʳᵐˢ, digits=0)

	end
end

# ╔═╡ 23e3d550-089a-4a1a-a866-2648bffc704d
md"""
### 4.3.6 -- Observações e limitações do ensaio de curto-circuito

- **Queda de velocidade.** A frequência desceu para $(round(minimum(f_med), digits=1)) Hz no início e recuperou para $(round(f_med[end], digits=1)) Hz ao fim de 450 ms (``n = 30\,f``, ou seja um mínimo de ≈ $(round(Int, 30*minimum(f_med))) rpm). O grupo motor CC–alternador tem pouca inércia face ao binário de travagem do curto-circuito, e a hipótese de velocidade constante do modelo clássico não se verifica.
- **Calibre da sonda.** O primeiro pico, $(ipico_r) A, ultrapassa o calibre de 100 A da Micsig CP2100A. Os dois primeiros meios-ciclos têm amplitudes quase iguais (≈112 e ≈109 A), o que pode resultar de saturação da sonda: ``I'`` e ``X_d'`` devem ser lidos com reserva.
- **Corrente de excitação.** Depois do pico inicial a corrente média de excitação desce abaixo do valor de vazio (≈0,78 A contra ≈0,93 A entre 40 e 100 ms) e recupera depois. Como ``E_0 \propto I_{exc}`` (e ``\propto n``), a amplitude CA da corrente do estator passa por um mínimo de ≈11–12 A antes de estabilizar em ≈15 A, comportamento que o modelo de duas constantes de tempo não reproduz.
- **Componente CC pequena.** Os primeiros picos são quase simétricos: na fase medida o ângulo de falha deixou pouca componente contínua, pelo que ``T_a`` fica mal determinado (o ajuste dá $(Ta_ms_r) ms, com grande incerteza). Com o registo de uma só fase não é possível escolher a fase com maior assimetria.
- **Ausência de período subtransitório.** O alternador da bancada 3 não tem barras amortecedoras; o modelo com ``X_d''`` e ``T_d''`` não melhora o ajuste e dá valores sem significado físico (``X_d'' > X_d'``), o que é coerente.
- **Ordem de grandeza.** Com ``Z_b = 400^2/9000 = 17{,}8\;\Omega``: ``x_d`` ≈ $(xd_pu_r) pu, valor típico de pólos salientes. Já ``x_d'`` ≈ $(xd1_pu_r) pu é baixo para uma máquina deste porte (habitual 0,15–0,35 pu), o que reforça as reservas sobre o início do registo.
"""

# ╔═╡ de949862-efbc-44a6-b95b-103c630e967a
aside((md"""
!!! info "Resumo"
	Valores calculados pelo *notebook* com os cursores e selecções actuais.
"""), v_offset=115)

# ╔═╡ 0b19c3a1-4ba0-40ea-bacd-e32f92cfe596
begin
	pmec_r      = pᵐᵉᶜ
	pFe_max_r   = round(Int, pₗₒₛₛₑₛ[1] - pᵐᵉᶜ)
	dpmec_r     = round(Δpᵐᵉᶜ_max, digits=1)
	dpmec_pct_r = round(100*Δpᵐᵉᶜ_max/pᵐᵉᶜ, digits=1)
	Tp_r        = round(pᵐᵉᶜ/ω_ref, digits=3)
	Tp_ref_r    = round(Tₚ, digits=3)
	Ke_pct_r    = round(Int, 100*Ke/(Ke + Kd*ω_ref))
	ipico_r     = round(maximum(abs.(i₁)), digits=1)
	ipico_pu_r  = round(maximum(abs.(i₁))/(√2*12), digits=1)
	Iperm_rms_r = round(I_env_perm/√2, digits=1)
	Xd1_env_r   = round(√2*E₀/I1_env, digits=2)
	Ta_ms_r     = round(1000*Tₐ, digits=1)
	xd_pu_r     = round(Xd_env/17.78, digits=2)
	xd1_pu_r    = round(Xd1/17.78, digits=3)
end;

# ╔═╡ cb30455b-5fb5-4125-af4a-d5a3be97fcf5
md"""
# 5 - Conclusões
"""

# ╔═╡ 378527c4-a316-423b-8ef7-6f5a5e8b81e6
md"""
O trabalho permitiu caracterizar o regime transitório mecânico do motor CC e o regime transitório eléctrico do alternador síncrono em curto-circuito. As tabelas seguintes resumem os valores obtidos; as principais conclusões são:

- **Separação de perdas.** As perdas ``p_{mec+Fe}`` crescem com a tensão (com o fluxo). A extrapolação para ``U = 0`` dá ``p_{mec}`` = $(pmec_r) W, o que corresponde a um binário de perdas ``T_p`` = $(Tp_r) Nm a 1500 rpm. As perdas no ferro a fluxo máximo valem ≈ $(pFe_max_r) W.
- **Velocidade não constante.** O desvio de ±10 rpm afecta cada ponto em menos de 1,5 % e ``p_{mec}`` em ± $(dpmec_r) W (majorante); o ponto a 1274,9 rpm tinha de ser excluído. A incerteza dominante de ``p_{mec}`` é a da extrapolação.
- **Desaceleração.** O modelo de primeira ordem com atrito viscoso e de Coulomb reproduz bem a curva medida (tempos até 20 rpm: $(round(t_lim_med, digits=1)) s medido, $(round(t_lim_mod, digits=1)) s modelo). Dominância do atrito de Coulomb: a 1500 rpm ``K_e`` representa $(Ke_pct_r) % do binário de perdas, daí a curva quase rectilínea.
- **Curto-circuito.** A corrente atinge ≈ $(round(Int, ipico_r)) A de pico (≈ $(ipico_pu_r)× o pico da corrente nominal de 12 A) e decai em algumas dezenas de milissegundos para ≈ $(Iperm_rms_r) A eficazes. Os disjuntores e relés de protecção têm de suportar e interromper este primeiro pico, e não apenas a corrente de regime permanente.
- **Limitações.** A queda de velocidade durante o curto-circuito, a possível saturação da sonda de corrente nos primeiros meios-ciclos e a pequena componente contínua na fase medida limitam a exactidão de ``X_d'`` e ``T_a``.
"""

# ╔═╡ d37179c2-e371-460d-88cd-1a28a3b33054
md"""

**Ensaio de separação das perdas mecânicas e magnéticas**, ``p_{mec+Fe}``:

 ``p_{mec}=`` $(pmec_r) W ``\;`` (± $(dpmec_r) W devido à velocidade, ``k`` = $(k_vel))

"""

# ╔═╡ 7e58216c-09c6-4e95-b019-87cca8dd8f72
md"""

| Parâmetros mecânicos ``\quad`` | Obtidos |
|---:|:---|
| Perdas de referência, ``P_{ref}`` (W):``\quad`` | $(round(P_ref, digits=1)) |
| Binário de perdas a 1500 rpm, ``T_p`` (Nm):``\quad`` | $(Tp_ref_r) |
| Momento de inércia (kg·m²), ``J``:``\quad`` |  $(round(J, digits=4)) |
| Coeficiente de atrito viscoso ou dinâmico (Nm/rads⁻¹), ``K_d``:``\quad`` | $(round(Kd, sigdigits=4)) |
| Coeficiente de atrito de Coulomb ou estático (Nm), ``K_e``:``\quad`` | $(round(Ke, digits=4)) |

"""

# ╔═╡ 5d418e52-b08e-404f-bd1a-e8d3c12ffc23
md"""






"""

# ╔═╡ 564ac000-a2b6-44f8-a8be-1d73917bbaf3
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""

| Parâmetros $\quad$ | Obtidos |
|---:|:---|
| Reactância subtransitória, $X''_d \:(\Omega)$:$\quad$ |  $(Xd2) |
| Reactância transitória, $X'_d \:(\Omega)$:$\quad$ | $(Xd1) | 
| Reactância síncrona eixo directo, $X_d \:(\Omega)$:$\quad$ | $(Xd) | 
| Constante de tempo subtransitória, $T''_d \:(\rm s)$:$\quad$ | $(Td2) | 
| Constante de tempo transitória, $T'_d \:(\rm s)$:$\quad$ | $(Td1) | 
| Constante de tempo da armadura, $T_a \:(\rm s)$:$\quad$ | $(Tₐ) |

"""

	elseif bancada=="B#2" || bancada=="B#3"

		
		md"""

| Parâmetros $\quad$ | Obtidos |
|---:|:---|
| Reactância transitória, $X'_d \:(\Omega)$:$\quad$ | $(Xd1) | 
| Reactância síncrona eixo directo, $X_d \:(\Omega)$:$\quad$ | $(Xd) | 
| Constante de tempo transitória, $T'_d \:(\rm s)$:$\quad$ | $(Td1) | 
| Constante de tempo da armadura, $T_a \:(\rm s)$:$\quad$ | $(Tₐ) |

"""

	end
end

# ╔═╡ 297f2c6e-2112-45b4-98ed-39671587950d
let
	if bancada=="B#4" || bancada=="B#5" || bancada=="B#CA"

		md"""
| Correntes de curto-circuito $\quad$ | $(\rm{A})$ |
|---:|:---:|
| Componente subtransitória máxima, $I''$:$\quad$ | $(round(I′′, digits=1)) |
| Componente transitória máxima, $I'$:$\quad$ | $(round(I′, digits=1)) |
| Regime permanente (valor máximo), $I$:$\quad$ | $(round(I, digits=1)) |
| Componente contínua máxima, $I_{cc}^{dc_{máx}}$:$\quad$ | $(round(Iᵈᶜₘₐₓ, digits=1)) |
| Corrente de curto-circuito máxima, $I_{cc}^{máx}$:$\quad$ | $(round(Iccₘₐₓ, digits=1)) |
| Valor eficaz da corrente de curto-circuito máxima, $I_{cc}^{rms}$:$\quad$ | $(round(Iccʳᵐˢ, digits=1)) |
"""

	elseif bancada=="B#2" || bancada=="B#3"
		
		md"""
| Correntes de curto-circuito $\quad$ | $(\rm{A})$ |
|---:|:---:|
| Componente transitória máxima, $I'$:$\quad$ | $(round(I′, digits=1)) |
| Regime permanente (valor máximo), $I$:$\quad$ | $(round(I, digits=1)) |
| Componente contínua máxima, $I_{cc}^{dc_{máx}}$:$\quad$ | $(round(Iᵈᶜₘₐₓ, digits=1)) |
| Corrente de curto-circuito máxima, $I_{cc}^{máx}$:$\quad$ | $(round(Iccₘₐₓ, digits=1)) |
| Valor eficaz da corrente de curto-circuito máxima, $I_{cc}^{rms}$:$\quad$ | $(round(Iccʳᵐˢ, digits=1)) |
"""
	end
end

# ╔═╡ ffe4953b-dec7-4248-8703-76504e7553f1
md"""






"""

# ╔═╡ 9642d81b-cee3-425c-9b9c-d7089b2adeb3


# ╔═╡ a8caebc7-13e9-470c-90a7-c6f0797bbd78
md"""
# Bibliografia

[^1]: [SAHDEV, S. K., "Electrical Machines", Cambridge University Press, 2018.](https://catalogo.isel.pt/cgi-bin/koha/opac-detail.pl?biblionumber=29192) Secção: "5.35 – Swinburne’s Test", p. 474.

[^2]: [IEEE Guide: Test Procedures for Direct-Current Machines, IEEE Std 113-1985, New York, 1985.](https://2526moodle.isel.pt/mod/folder/view.php?id=195248) Secção: “5.6 Measurement of Rotational Losses”, p. 21.

[^3]: [IEEE Guide: Test Procedures for Direct-Current Machines, IEEE Std 113-1985, New York, 1985.](https://2526moodle.isel.pt/mod/folder/view.php?id=195248) Secção: “7.7 Moment of Inertia Measurement”, p. 31.

[^4]: IEEE Guide for Test Procedures for Synchronous Machines, IEEE Std 115. Secção sobre o ensaio de curto-circuito súbito (*sudden short-circuit test*).

[^5]: LUÍS, R., *notebooks* [DecelerationTest.jl](https://ricardo-luis.github.io/me-2/DecelerationTest.html) e [SCsynAlt.jl](https://ricardo-luis.github.io/me-2/SCsynAlt.html), colecção "*Notebooks* Computacionais Aplicados a Máquinas Eléctricas II".

"""

# ╔═╡ 0f8411f9-ba0f-4d53-aed8-d0a60a8adda0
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

# ╔═╡ 27ff3bd7-b3b5-40dc-891d-04200e12d89e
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

# ╔═╡ f123390d-961b-4625-84f3-fb5f3a7bc0a9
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

# ╔═╡ 7bb1e678-2b40-46f5-a94b-4021195285e1
md"""
# *Notebook*
"""

# ╔═╡ d4ed5f43-3a6d-40ca-bfc8-869938789d7e
md"""
Documentação das bibliotecas Julia utilizadas: [PlutoUI](https://featured.plutojl.org/basic/plutoui.jl), [PlutoTeachingTools](https://juliapluto.github.io/PlutoTeachingTools.jl/example.html), [CSV](https://csv.juliadata.org/stable/), [DataFrames](https://dataframes.juliadata.org/stable/), [HTTP](https://juliaweb.github.io/HTTP.jl/stable/), [Plots](https://docs.juliaplots.org/stable/), [EasyFit](https://github.com/m3g/EasyFit.jl).
"""

# ╔═╡ 8a2c8df3-765b-43bd-96ae-916485758339
begin
	version=VERSION
	md"""
	*Notebook* desenvolvido em `Julia` versão $(version).
	"""
end

# ╔═╡ 7fc592b2-1df6-4b31-9bc5-0724d1d384d8
TableOfContents(title="Índice", depth=4)

# ╔═╡ 4056b29c-37ca-4c06-a75e-2beb8cda7beb
md"""
|  |  |
|:--:|:--|
|  | Relatório do Grupo 3 construído sobre o *notebook* [TL5.jl](https://ricardo-luis.github.io/me-2/TL5.html), parte da colecção "[_Notebooks_ Computacionais Aplicados a Máquinas Elétricas II](https://ricardo-luis.github.io/me-2/)" de Ricardo Luís. |
| **Terms of Use** | All narrative and visual content is shared under the Creative Commons Attribution-ShareAlike 4.0 International License ([CC BY-SA 4.0](http://creativecommons.org/licenses/by-sa/4.0/)), while the Julia code snippets are released under the [MIT License](https://www.tldrlegal.com/license/mit-license).|
|  | Notebook base: $©$ 2022-2026 [Ricardo Luís](https://ricardo-luis.github.io). Adaptação: Grupo 3, 2026. |
"""

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
CSV = "336ed68f-0bac-5ca0-87d4-7b16caf5d00b"
DataFrames = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
EasyFit = "fde71243-0cda-4261-b7c7-4845bd106b21"
HTTP = "cd3eb016-35fb-5094-929b-558a96fad6f3"
Plots = "91a5bcdd-55d7-5caf-9e0b-520d859cae80"
PlutoTeachingTools = "661c6b06-c737-4d37-b85c-46df65de6f69"
PlutoUI = "7f904dfe-b85e-4ff6-b463-dae2292396a8"

[compat]
CSV = "~0.10.15"
DataFrames = "~1.7.1"
EasyFit = "~0.6.12"
HTTP = "~1.11.0"
Plots = "~1.41.7"
PlutoTeachingTools = "~0.4.7"
PlutoUI = "~0.7.83"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.0"
manifest_format = "2.1"
project_hash = "7c40827399c5fe7455f7fb434fe0aaac59cd69e2"

[[deps.ADTypes]]
deps = ["PrecompileTools"]
git-tree-sha1 = "629de23e1c16911b439dabd2303c08af9575b226"
registries = "General"
uuid = "47edcb42-4c32-4615-8424-f2b9edc5f35b"
version = "1.24.0"

    [deps.ADTypes.extensions]
    ADTypesChainRulesCoreExt = "ChainRulesCore"
    ADTypesConstructionBaseExt = "ConstructionBase"
    ADTypesEnzymeCoreExt = "EnzymeCore"

    [deps.ADTypes.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    ConstructionBase = "187b0558-2788-49d3-abe0-74a17ed4e7c9"
    EnzymeCore = "f151be2c-9106-41f4-ab19-57ee4f262869"

[[deps.AbstractPlutoDingetjes]]
git-tree-sha1 = "e71ee7b4aa06b045259a7d6101e1cb45ad140bce"
registries = "General"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.4.1"

[[deps.Accessors]]
deps = ["CompositionsBase", "ConstructionBase", "Dates", "InverseFunctions", "MacroTools"]
git-tree-sha1 = "7063ad1083578215c7c4bf410368150abe8d5524"
registries = "General"
uuid = "7d9f7c33-5ae7-4f3b-8dc6-eff91059b697"
version = "0.1.45"

    [deps.Accessors.extensions]
    AxisKeysExt = "AxisKeys"
    IntervalSetsExt = "IntervalSets"
    LinearAlgebraExt = "LinearAlgebra"
    StaticArraysExt = "StaticArrays"
    StructArraysExt = "StructArrays"
    TestExt = "Test"
    UnitfulExt = "Unitful"

    [deps.Accessors.weakdeps]
    AxisKeys = "94b1ba4f-4ee9-5380-92f1-94cde586c3c5"
    IntervalSets = "8197267c-284f-5f27-9208-e0e47529a953"
    LinearAlgebra = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"
    StructArrays = "09ab397b-f2b6-538f-b94a-2f83cf4a842a"
    Test = "8dfed614-e22c-5e08-85e1-65c5234f0b40"
    Unitful = "1986cc42-f94f-5a68-af5c-568840ba703d"

[[deps.Adapt]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "daa72978cd7a624246e894a4f4f067706d4e17e2"
registries = "General"
uuid = "79e6a3ab-5dfb-504d-930d-738a2a938a0e"
version = "4.7.0"

    [deps.Adapt.extensions]
    AdaptSparseArraysExt = "SparseArrays"
    AdaptStaticArraysExt = "StaticArrays"

    [deps.Adapt.weakdeps]
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"

[[deps.AliasTables]]
deps = ["PtrArrays", "Random"]
git-tree-sha1 = "9876e1e164b144ca45e9e3198d0b689cadfed9ff"
registries = "General"
uuid = "66dad0bd-aa9a-41b7-9441-69ab47430ed8"
version = "1.1.3"

[[deps.ArgTools]]
uuid = "0dad84c5-d112-42e6-8d28-ef12dabb789f"
version = "1.1.2"

[[deps.ArrayInterface]]
deps = ["Adapt", "LinearAlgebra"]
git-tree-sha1 = "daf5b2aab5b1c1fdcb65b05883cdb4b18abac1b9"
registries = "General"
uuid = "4fba245c-0d91-5ea0-9b3e-6abc04ee57a9"
version = "7.30.1"

    [deps.ArrayInterface.extensions]
    ArrayInterfaceAMDGPUExt = "AMDGPU"
    ArrayInterfaceBandedMatricesExt = "BandedMatrices"
    ArrayInterfaceBlockBandedMatricesExt = "BlockBandedMatrices"
    ArrayInterfaceCUDAExt = "CUDA"
    ArrayInterfaceCUDSSExt = ["CUDSS", "CUDA"]
    ArrayInterfaceChainRulesCoreExt = "ChainRulesCore"
    ArrayInterfaceChainRulesExt = "ChainRules"
    ArrayInterfaceFillArraysExt = "FillArrays"
    ArrayInterfaceGPUArraysCoreExt = "GPUArraysCore"
    ArrayInterfaceGPUArraysCoreTrackerExt = ["GPUArraysCore", "Tracker"]
    ArrayInterfaceMetalExt = "Metal"
    ArrayInterfaceReverseDiffExt = "ReverseDiff"
    ArrayInterfaceSparseArraysExt = "SparseArrays"
    ArrayInterfaceStaticArraysCoreExt = "StaticArraysCore"
    ArrayInterfaceTrackerExt = "Tracker"

    [deps.ArrayInterface.weakdeps]
    AMDGPU = "21141c5a-9bdb-4563-92ae-f87d6854732e"
    BandedMatrices = "aae01518-5342-5314-be14-df237901396f"
    BlockBandedMatrices = "ffab5731-97b5-5995-9138-79e8c1846df0"
    CUDA = "052768ef-5323-5732-b1bb-66c8b64840ba"
    CUDSS = "45b445bb-4962-46a0-9369-b4df9d0f772e"
    ChainRules = "082447d4-558c-5d27-93f4-14fc19e9eca2"
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    FillArrays = "1a297f60-69ca-5386-bcde-b61e274b549b"
    GPUArraysCore = "46192b85-c4d5-4398-a991-12ede77f4527"
    Metal = "dde4c033-4e86-420c-a63e-0dd931031962"
    ReverseDiff = "37e2e3b7-166d-5795-8a7a-e32c996b4267"
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    StaticArraysCore = "1e83bf80-4336-4d27-bf5d-d5a4f845583c"
    Tracker = "9f7883ad-71c0-57eb-9f7f-b5c9e6d3789c"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.BitFlags]]
git-tree-sha1 = "bbe1079eecf9c9fbb52765193ad2bae27ae09bc8"
registries = "General"
uuid = "d1d4a3ce-64b1-5f1a-9ba4-7e7e69966f35"
version = "0.1.10"

[[deps.Bzip2_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "1b96ea4a01afe0ea4090c5c8039690672dd13f2e"
registries = "General"
uuid = "6e34b625-4abd-537c-b88f-471c36dfa7a0"
version = "1.0.9+0"

[[deps.CSV]]
deps = ["CodecZlib", "Dates", "FilePathsBase", "InlineStrings", "Mmap", "Parsers", "PooledArrays", "PrecompileTools", "SentinelArrays", "Tables", "Unicode", "WeakRefStrings", "WorkerUtilities"]
git-tree-sha1 = "deddd8725e5e1cc49ee205a1964256043720a6c3"
registries = "General"
uuid = "336ed68f-0bac-5ca0-87d4-7b16caf5d00b"
version = "0.10.15"

[[deps.Cairo_jll]]
deps = ["Artifacts", "Bzip2_jll", "CompilerSupportLibraries_jll", "Fontconfig_jll", "FreeType2_jll", "Glib_jll", "JLLWrappers", "Libdl", "Pixman_jll", "Xorg_libXext_jll", "Xorg_libXrender_jll", "Zlib_jll", "libpng_jll"]
git-tree-sha1 = "1fa950ebc3e37eccd51c6a8fe1f92f7d86263522"
registries = "General"
uuid = "83423d85-b0ee-5818-9007-b63ccbeb887a"
version = "1.18.7+0"

[[deps.CodecZlib]]
deps = ["TranscodingStreams", "Zlib_jll"]
git-tree-sha1 = "970758a3d591a2a5c2a907c53f2e2f8c1b1d3537"
registries = "General"
uuid = "944b1d66-785c-5afd-91f1-9de20f533193"
version = "0.7.9"

[[deps.ColorSchemes]]
deps = ["ColorTypes", "ColorVectorSpace", "Colors", "FixedPointNumbers", "PrecompileTools", "Random"]
git-tree-sha1 = "b0fd3f56fa442f81e0a47815c92245acfaaa4e34"
registries = "General"
uuid = "35d6a980-a343-548e-a6ea-1d62b119f2f4"
version = "3.31.0"

[[deps.ColorTypes]]
deps = ["FixedPointNumbers", "Random"]
git-tree-sha1 = "67e11ee83a43eb71ddc950302c53bf33f0690dfe"
registries = "General"
uuid = "3da002f7-5984-5a60-b8a6-cbb66c0b333f"
version = "0.12.1"
weakdeps = ["StyledStrings"]

    [deps.ColorTypes.extensions]
    StyledStringsExt = "StyledStrings"

[[deps.ColorVectorSpace]]
deps = ["ColorTypes", "FixedPointNumbers", "LinearAlgebra", "Requires", "Statistics", "TensorCore"]
git-tree-sha1 = "8b3b6f87ce8f65a2b4f857528fd8d70086cd72b1"
registries = "General"
uuid = "c3611d14-8923-5661-9e6a-0046d554d3a4"
version = "0.11.0"
weakdeps = ["SpecialFunctions"]

    [deps.ColorVectorSpace.extensions]
    SpecialFunctionsExt = "SpecialFunctions"

[[deps.Colors]]
deps = ["ColorTypes", "FixedPointNumbers", "Reexport"]
git-tree-sha1 = "37ea44092930b1811e666c3bc38065d7d87fcc74"
registries = "General"
uuid = "5ae59095-9a9b-59fe-a467-6f913c188581"
version = "0.13.1"

[[deps.CommonSolve]]
deps = ["PrecompileTools"]
git-tree-sha1 = "6c389fa857f6ca5a95474b52a52023fd77f24cb7"
registries = "General"
uuid = "38540f10-b2f7-11e9-35d8-d573e4eb0ff2"
version = "0.2.14"

[[deps.CommonSubexpressions]]
deps = ["MacroTools"]
git-tree-sha1 = "cda2cfaebb4be89c9084adaca7dd7333369715c5"
registries = "General"
uuid = "bbf7d656-a473-5ed7-a52c-81e309532950"
version = "0.3.1"

[[deps.Compat]]
deps = ["TOML", "UUIDs"]
git-tree-sha1 = "9d8a54ce4b17aa5bdce0ea5c34bc5e7c340d16ad"
registries = "General"
uuid = "34da2185-b29b-5c13-b0c7-acf172513d20"
version = "4.18.1"
weakdeps = ["Dates", "LinearAlgebra"]

    [deps.Compat.extensions]
    CompatLinearAlgebraExt = "LinearAlgebra"

[[deps.CompilerSupportLibraries_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "e66e0078-7015-5450-92f7-15fbd957f2ae"
version = "1.5.5+2"

[[deps.CompositionsBase]]
git-tree-sha1 = "802bb88cd69dfd1509f6670416bd4434015693ad"
registries = "General"
uuid = "a33af91c-f02d-484b-be07-31d278c5ca2b"
version = "0.1.2"
weakdeps = ["InverseFunctions"]

    [deps.CompositionsBase.extensions]
    CompositionsBaseInverseFunctionsExt = "InverseFunctions"

[[deps.ConcurrentUtilities]]
deps = ["Serialization", "Sockets"]
git-tree-sha1 = "3c9be947934c38475bafe822c6d61aaed17f0738"
registries = "General"
uuid = "f0e56b4a-5159-44fe-b623-3e5288b988bb"
version = "2.6.0"

[[deps.ConstructionBase]]
git-tree-sha1 = "b4b092499347b18a015186eae3042f72267106cb"
registries = "General"
uuid = "187b0558-2788-49d3-abe0-74a17ed4e7c9"
version = "1.6.0"

    [deps.ConstructionBase.extensions]
    ConstructionBaseIntervalSetsExt = "IntervalSets"
    ConstructionBaseLinearAlgebraExt = "LinearAlgebra"
    ConstructionBaseStaticArraysExt = "StaticArrays"

    [deps.ConstructionBase.weakdeps]
    IntervalSets = "8197267c-284f-5f27-9208-e0e47529a953"
    LinearAlgebra = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"

[[deps.Contour]]
git-tree-sha1 = "439e35b0b36e2e5881738abc8857bd92ad6ff9a8"
registries = "General"
uuid = "d38c429a-6771-53c6-b99e-75d170b6e991"
version = "0.6.3"

[[deps.Crayons]]
git-tree-sha1 = "54b76cbb40d9a0f5368c880725b2f141da77c94f"
registries = "General"
uuid = "a8cc5b0e-0ffa-5ad4-8c14-923d3ee1735f"
version = "4.2.0"

[[deps.DataAPI]]
git-tree-sha1 = "abe83f3a2f1b857aac70ef8b269080af17764bbe"
registries = "General"
uuid = "9a962f9c-6df0-11e9-0e5d-c546b8b5ee8a"
version = "1.16.0"

[[deps.DataFrames]]
deps = ["Compat", "DataAPI", "DataStructures", "Future", "InlineStrings", "InvertedIndices", "IteratorInterfaceExtensions", "LinearAlgebra", "Markdown", "Missings", "PooledArrays", "PrecompileTools", "PrettyTables", "Printf", "Random", "Reexport", "SentinelArrays", "SortingAlgorithms", "Statistics", "TableTraits", "Tables", "Unicode"]
git-tree-sha1 = "a37ac0840a1196cd00317b57e39d6586bf0fd6f6"
registries = "General"
uuid = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
version = "1.7.1"

[[deps.DataStructures]]
deps = ["OrderedCollections"]
git-tree-sha1 = "b0bc6d2cad1fed8b7fd59a1551a991cb3d2809e6"
registries = "General"
uuid = "864edb3b-99cc-5e75-8d2d-829cb0a9cfe8"
version = "0.19.6"

[[deps.DataValueInterfaces]]
git-tree-sha1 = "bfc1187b79289637fa0ef6d4436ebdfe6905cbd6"
registries = "General"
uuid = "e2d170a0-9d28-54be-80f0-106bbe20a464"
version = "1.0.0"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.Dbus_jll]]
deps = ["Artifacts", "Expat_jll", "JLLWrappers", "Libdl"]
git-tree-sha1 = "473e9afc9cf30814eb67ffa5f2db7df82c3ad9fd"
registries = "General"
uuid = "ee1fde0b-3d02-5ea6-8484-8dfef6360eab"
version = "1.16.2+0"

[[deps.DelimitedFiles]]
deps = ["Mmap"]
git-tree-sha1 = "9e2f36d3c96a820c678f2f1f1782582fcf685bae"
registries = "General"
uuid = "8bb1440f-4735-579b-a4ab-409b98df4dab"
version = "1.9.1"

[[deps.DiffResults]]
deps = ["StaticArraysCore"]
git-tree-sha1 = "782dd5f4561f5d267313f23853baaaa4c52ea621"
registries = "General"
uuid = "163ba53b-c6d8-5494-b064-1a9d43ac40c5"
version = "1.1.0"

[[deps.DiffRules]]
deps = ["IrrationalConstants", "LogExpFunctions", "NaNMath", "Random", "SpecialFunctions"]
git-tree-sha1 = "79a2aca180a85c690c58a020d47b426954b590f8"
registries = "General"
uuid = "b552c78f-8df3-52c6-915a-8e097449b14b"
version = "1.16.0"

[[deps.DifferentiationInterface]]
deps = ["ADTypes", "LinearAlgebra"]
git-tree-sha1 = "0693d8b0a4608ff289d228ab4c598df5894845cd"
registries = "General"
uuid = "a0c0ee7d-e4b9-4e03-894e-1c5f64a51d63"
version = "0.7.21"

    [deps.DifferentiationInterface.extensions]
    DifferentiationInterfaceChainRulesCoreExt = "ChainRulesCore"
    DifferentiationInterfaceDiffractorExt = "Diffractor"
    DifferentiationInterfaceEnzymeExt = ["EnzymeCore", "Enzyme"]
    DifferentiationInterfaceFastDifferentiationExt = "FastDifferentiation"
    DifferentiationInterfaceFiniteDiffExt = "FiniteDiff"
    DifferentiationInterfaceFiniteDifferencesExt = "FiniteDifferences"
    DifferentiationInterfaceForwardDiffExt = ["ForwardDiff", "DiffResults"]
    DifferentiationInterfaceGPUArraysCoreExt = ["GPUArraysCore", "Adapt"]
    DifferentiationInterfaceGTPSAExt = "GTPSA"
    DifferentiationInterfaceHyperHessiansExt = "HyperHessians"
    DifferentiationInterfaceMooncakeExt = "Mooncake"
    DifferentiationInterfacePolyesterForwardDiffExt = ["PolyesterForwardDiff", "ForwardDiff", "DiffResults"]
    DifferentiationInterfaceReverseDiffExt = ["ReverseDiff", "DiffResults"]
    DifferentiationInterfaceSparseArraysExt = "SparseArrays"
    DifferentiationInterfaceSparseConnectivityTracerExt = "SparseConnectivityTracer"
    DifferentiationInterfaceSparseMatrixColoringsExt = "SparseMatrixColorings"
    DifferentiationInterfaceStaticArraysExt = "StaticArrays"
    DifferentiationInterfaceSymbolicsExt = "Symbolics"
    DifferentiationInterfaceTrackerExt = "Tracker"
    DifferentiationInterfaceZygoteExt = ["Zygote", "ForwardDiff"]

    [deps.DifferentiationInterface.weakdeps]
    Adapt = "79e6a3ab-5dfb-504d-930d-738a2a938a0e"
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    DiffResults = "163ba53b-c6d8-5494-b064-1a9d43ac40c5"
    Diffractor = "9f5e2b26-1114-432f-b630-d3fe2085c51c"
    Enzyme = "7da242da-08ed-463a-9acd-ee780be4f1d9"
    EnzymeCore = "f151be2c-9106-41f4-ab19-57ee4f262869"
    FastDifferentiation = "eb9bf01b-bf85-4b60-bf87-ee5de06c00be"
    FiniteDiff = "6a86dc24-6348-571c-b903-95158fe2bd41"
    FiniteDifferences = "26cc04aa-876d-5657-8c51-4c34ba976000"
    ForwardDiff = "f6369f11-7733-5829-9624-2563aa707210"
    GPUArraysCore = "46192b85-c4d5-4398-a991-12ede77f4527"
    GTPSA = "b27dd330-f138-47c5-815b-40db9dd9b6e8"
    HyperHessians = "06b494a0-c8e0-40cc-ad32-d99506a00a6c"
    Mooncake = "da2b9cff-9c12-43a0-ae48-6db2b0edb7d6"
    PolyesterForwardDiff = "98d1487c-24ca-40b6-b7ab-df2af84e126b"
    ReverseDiff = "37e2e3b7-166d-5795-8a7a-e32c996b4267"
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    SparseConnectivityTracer = "9f842d2f-2579-4b1d-911e-f412cf18a3f5"
    SparseMatrixColorings = "0a514795-09f3-496d-8182-132a7b665d35"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"
    Symbolics = "0c5d862f-8b57-4792-8d23-62f2024744c7"
    Tracker = "9f7883ad-71c0-57eb-9f7f-b5c9e6d3789c"
    Zygote = "e88e6eb3-aa80-5325-afca-941959d7151f"

[[deps.Distributed]]
deps = ["Random", "Serialization", "Sockets"]
uuid = "8ba89e20-285c-5b6f-9357-94700520ee1b"
version = "1.11.0"

[[deps.Distributions]]
deps = ["AliasTables", "FillArrays", "LinearAlgebra", "PDMats", "Printf", "QuadGK", "Random", "Roots", "SpecialFunctions", "Statistics", "StatsAPI", "StatsBase", "StatsFuns"]
git-tree-sha1 = "a958ab3a40c755563f5e1405c0846cb0446bf19d"
registries = "General"
uuid = "31c24e10-a181-5473-b8eb-7969acd0382f"
version = "0.25.131"

    [deps.Distributions.extensions]
    DistributionsChainRulesCoreExt = "ChainRulesCore"
    DistributionsDensityInterfaceExt = "DensityInterface"
    DistributionsSparseConnectivityTracerExt = "SparseConnectivityTracer"
    DistributionsTestExt = "Test"

    [deps.Distributions.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    DensityInterface = "b429d917-457f-4dbc-8f4c-0cc954292b1d"
    SparseConnectivityTracer = "9f842d2f-2579-4b1d-911e-f412cf18a3f5"
    Test = "8dfed614-e22c-5e08-85e1-65c5234f0b40"

[[deps.DocStringExtensions]]
git-tree-sha1 = "7442a5dfe1ebb773c29cc2962a8980f47221d76c"
registries = "General"
uuid = "ffbed154-4ef7-542d-bbb7-c09d3a79fcae"
version = "0.9.5"

[[deps.Downloads]]
deps = ["ArgTools", "FileWatching", "LibCURL", "NetworkOptions"]
uuid = "f43a241f-c20a-4ad4-852c-f6b1247861c6"
version = "1.7.0"

[[deps.EasyFit]]
deps = ["LsqFit", "Parameters", "Statistics", "TestItems", "Unitful"]
git-tree-sha1 = "543f0c01770c33ae511ec2b9302fb6565d92c3c4"
registries = "General"
uuid = "fde71243-0cda-4261-b7c7-4845bd106b21"
version = "0.6.12"

    [deps.EasyFit.extensions]
    SplineFitExt = "Interpolations"

    [deps.EasyFit.weakdeps]
    Interpolations = "a98d9a8b-a2ab-59e6-89dd-64a1c18fca59"

[[deps.EpollShim_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "8a4be429317c42cfae6a7fc03c31bad1970c310d"
registries = "General"
uuid = "2702e6a9-849d-5ed8-8c21-79e8b8f9ee43"
version = "0.0.20230411+1"

[[deps.ExceptionUnwrapping]]
deps = ["Test"]
git-tree-sha1 = "d36f682e590a83d63d1c7dbd287573764682d12a"
registries = "General"
uuid = "460bff9d-24e4-43bc-9d9f-a8973cb893f4"
version = "0.1.11"

[[deps.Expat_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "2bfb1e047e2ad0a5ca94365340bde8005d637568"
registries = "General"
uuid = "2e619515-83b5-522b-bb60-26c02a35a201"
version = "2.8.4+0"

[[deps.FFMPEG]]
deps = ["FFMPEG_jll"]
git-tree-sha1 = "95ecf07c2eea562b5adbd0696af6db62c0f52560"
registries = "General"
uuid = "c87230d0-a227-11e9-1b43-d7ebe4e7570a"
version = "0.4.5"

[[deps.FFMPEG_jll]]
deps = ["Artifacts", "Bzip2_jll", "FreeType2_jll", "FriBidi_jll", "JLLWrappers", "LAME_jll", "Libdl", "Ogg_jll", "OpenSSL_jll", "Opus_jll", "PCRE2_jll", "Zlib_jll", "libaom_jll", "libass_jll", "libfdk_aac_jll", "libva_jll", "libvorbis_jll", "x264_jll", "x265_jll"]
git-tree-sha1 = "7a58e45171b63ed4782f2d36fdee8713a469e6e0"
registries = "General"
uuid = "b22a6f82-2f65-5046-a5b2-351ab43fb4e5"
version = "8.1.2+0"

[[deps.FilePathsBase]]
deps = ["Compat", "Dates"]
git-tree-sha1 = "3bab2c5aa25e7840a4b065805c0cdfc01f3068d2"
registries = "General"
uuid = "48062228-2e41-5def-b9a4-89aafe57970f"
version = "0.9.24"
weakdeps = ["Mmap", "Test"]

    [deps.FilePathsBase.extensions]
    FilePathsBaseMmapExt = "Mmap"
    FilePathsBaseTestExt = "Test"

[[deps.FileWatching]]
uuid = "7b1f6079-737a-58dc-b8bc-7a2ca5c1b5ee"
version = "1.11.0"

[[deps.FillArrays]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "5bad39456d9f0166184fce2248783dd9862645c1"
registries = "General"
uuid = "1a297f60-69ca-5386-bcde-b61e274b549b"
version = "1.17.0"

    [deps.FillArrays.extensions]
    FillArraysPDMatsExt = "PDMats"
    FillArraysSparseArraysExt = "SparseArrays"
    FillArraysStaticArraysExt = "StaticArrays"
    FillArraysStatisticsExt = "Statistics"

    [deps.FillArrays.weakdeps]
    PDMats = "90014a1f-27ba-587c-ab20-58faa44d9150"
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"
    Statistics = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"

[[deps.FiniteDiff]]
deps = ["ArrayInterface", "LinearAlgebra", "Setfield"]
git-tree-sha1 = "5031f23e040bf17082e5b52422d77b5e844eefb1"
registries = "General"
uuid = "6a86dc24-6348-571c-b903-95158fe2bd41"
version = "2.33.0"

    [deps.FiniteDiff.extensions]
    FiniteDiffBandedMatricesExt = "BandedMatrices"
    FiniteDiffBlockBandedMatricesExt = "BlockBandedMatrices"
    FiniteDiffSparseArraysExt = "SparseArrays"
    FiniteDiffStaticArraysExt = "StaticArrays"

    [deps.FiniteDiff.weakdeps]
    BandedMatrices = "aae01518-5342-5314-be14-df237901396f"
    BlockBandedMatrices = "ffab5731-97b5-5995-9138-79e8c1846df0"
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"

[[deps.FixedPointNumbers]]
deps = ["Random", "Statistics"]
git-tree-sha1 = "59af96b98217c6ef4ae0dfe065ac7c20831d1a84"
registries = "General"
uuid = "53c48c17-4a7d-5ca2-90c5-79b7896eea93"
version = "0.8.6"

[[deps.Fontconfig_jll]]
deps = ["Artifacts", "Bzip2_jll", "Expat_jll", "FreeType2_jll", "JLLWrappers", "Libdl", "Libuuid_jll", "Zlib_jll"]
git-tree-sha1 = "f85dac9a96a01087df6e3a749840015a0ca3817d"
registries = "General"
uuid = "a3f928ae-7b40-5064-980b-68af3947d34b"
version = "2.17.1+0"

[[deps.Format]]
git-tree-sha1 = "9c68794ef81b08086aeb32eeaf33531668d5f5fc"
registries = "General"
uuid = "1fa38f19-a742-5d3f-a2b9-30dd87b9d5f8"
version = "1.3.7"

[[deps.ForwardDiff]]
deps = ["CommonSubexpressions", "DiffResults", "DiffRules", "LinearAlgebra", "LogExpFunctions", "NaNMath", "Preferences", "Printf", "Random", "SpecialFunctions"]
git-tree-sha1 = "1b86cca764a61dcac4fef4c5e16e378e5ed6953c"
registries = "General"
uuid = "f6369f11-7733-5829-9624-2563aa707210"
version = "1.4.5"

    [deps.ForwardDiff.extensions]
    ForwardDiffStaticArraysExt = "StaticArrays"

    [deps.ForwardDiff.weakdeps]
    StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"

[[deps.FreeType2_jll]]
deps = ["Artifacts", "Bzip2_jll", "JLLWrappers", "Libdl", "Zlib_jll"]
git-tree-sha1 = "70329abc09b886fd2c5d94ad2d9527639c421e3e"
registries = "General"
uuid = "d7e528f0-a631-5988-bf34-fe36492bcfd7"
version = "2.14.3+1"

[[deps.FriBidi_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "7a214fdac5ed5f59a22c2d9a885a16da1c74bbc7"
registries = "General"
uuid = "559328eb-81f9-559d-9380-de523a88c83c"
version = "1.0.17+0"

[[deps.Future]]
deps = ["Random"]
uuid = "9fa8497b-333b-5362-9e8d-4d0656e87820"
version = "1.11.0"

[[deps.GLFW_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Libglvnd_jll", "Xorg_libXcursor_jll", "Xorg_libXi_jll", "Xorg_libXinerama_jll", "Xorg_libXrandr_jll", "libdecor_jll", "xkbcommon_jll"]
git-tree-sha1 = "64bbbb7d1499297751b536dd39c58b20750ab1db"
registries = "General"
uuid = "0656b61e-2033-5cc2-a64a-77c0f6c09b89"
version = "3.5.1+0"

[[deps.GR]]
deps = ["Artifacts", "Base64", "DelimitedFiles", "Downloads", "GR_jll", "JSON", "Libdl", "LinearAlgebra", "Preferences", "Printf", "Qt6Wayland_jll", "Random", "Serialization", "Sockets", "TOML", "Tar", "Test", "p7zip_jll"]
git-tree-sha1 = "4d777f73c46b46b8b5276206059cf8a195499314"
registries = "General"
uuid = "28b8d3ca-fb5f-59d9-8090-bfdbd6d07a71"
version = "0.73.27"

    [deps.GR.extensions]
    IJuliaExt = "IJulia"

    [deps.GR.weakdeps]
    IJulia = "7073ff75-c697-5162-941a-fcdaad2a7d2a"

[[deps.GR_jll]]
deps = ["Artifacts", "Bzip2_jll", "Cairo_jll", "FFMPEG_jll", "Fontconfig_jll", "FreeType2_jll", "GLFW_jll", "JLLWrappers", "JpegTurbo_jll", "Libdl", "Libtiff_jll", "Pixman_jll", "Qt6Base_jll", "Zlib_jll", "libpng_jll"]
git-tree-sha1 = "f8eb8f7ba13ea75083531647fc8faeda8d541f07"
registries = "General"
uuid = "d2c73de3-f751-5644-a686-071e5b155ba9"
version = "0.73.27+0"

[[deps.Gamma]]
deps = ["LogExpFunctions"]
git-tree-sha1 = "becc397f7cfb06e343496ae6ffb04818a851da51"
registries = "General"
uuid = "a0844989-3bd2-4988-8bea-c9407ab0941b"
version = "1.2.0"

[[deps.GettextRuntime_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "JLLWrappers", "Libdl", "Libiconv_jll"]
git-tree-sha1 = "45288942190db7c5f760f59c04495064eedf9340"
registries = "General"
uuid = "b0724c58-0f36-5564-988d-3bb0596ebc4a"
version = "0.22.4+0"

[[deps.Ghostscript_jll]]
deps = ["Artifacts", "JLLWrappers", "JpegTurbo_jll", "Libdl", "Zlib_jll"]
git-tree-sha1 = "38044a04637976140074d0b0621c1edf0eb531fd"
registries = "General"
uuid = "61579ee1-b43e-5ca0-a5da-69d92c66a64b"
version = "9.55.1+0"

[[deps.Glib_jll]]
deps = ["Artifacts", "GettextRuntime_jll", "JLLWrappers", "Libdl", "Libffi_jll", "Libiconv_jll", "Libmount_jll", "PCRE2_jll", "Zlib_jll"]
git-tree-sha1 = "090526e65de8f69648ac156daae153de8b56df62"
registries = "General"
uuid = "7746bdde-850d-59dc-9ae8-88ece973131d"
version = "2.88.3+0"

[[deps.Graphite2_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "69ffb934a5c5b7e086a0b4fee3427db2556fba6e"
registries = "General"
uuid = "3b182d85-2403-5c21-9c21-1e1f0cc25472"
version = "1.3.16+0"

[[deps.HTTP]]
deps = ["Base64", "CodecZlib", "ConcurrentUtilities", "Dates", "ExceptionUnwrapping", "Logging", "LoggingExtras", "MbedTLS", "NetworkOptions", "OpenSSL", "PrecompileTools", "Random", "SimpleBufferStream", "Sockets", "URIs", "UUIDs"]
git-tree-sha1 = "51059d23c8bb67911a2e6fd5130229113735fc7e"
registries = "General"
uuid = "cd3eb016-35fb-5094-929b-558a96fad6f3"
version = "1.11.0"

[[deps.HarfBuzz_jll]]
deps = ["Artifacts", "Cairo_jll", "Fontconfig_jll", "FreeType2_jll", "Glib_jll", "Graphite2_jll", "JLLWrappers", "Libdl", "Libffi_jll"]
git-tree-sha1 = "9d9531a9cb63a9edc33836414e82a07e81710de2"
registries = "General"
uuid = "2e76f6c2-a576-52d4-95c1-20adfe4de566"
version = "100.14004.0+0"

[[deps.HypergeometricFunctions]]
deps = ["Gamma", "LinearAlgebra"]
git-tree-sha1 = "31bb6c92405c084617facc1d7ed9eb6c402d061e"
registries = "General"
uuid = "34004b35-14d8-5ef3-9330-4cdb6864b03a"
version = "0.3.30"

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

[[deps.InlineStrings]]
git-tree-sha1 = "8f3d257792a522b4601c24a577954b0a8cd7334d"
registries = "General"
uuid = "842dd82b-1e85-43dc-bf29-5d0ee9dffc48"
version = "1.4.5"

    [deps.InlineStrings.extensions]
    ArrowTypesExt = "ArrowTypes"
    ParsersExt = "Parsers"

    [deps.InlineStrings.weakdeps]
    ArrowTypes = "31f734f8-188a-4ce0-8406-c8a06bd891cd"
    Parsers = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"

[[deps.InteractiveUtils]]
deps = ["Markdown"]
uuid = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
version = "1.11.0"

[[deps.InverseFunctions]]
git-tree-sha1 = "a779299d77cd080bf77b97535acecd73e1c5e5cb"
registries = "General"
uuid = "3587e190-3f89-42d0-90ee-14403ec27112"
version = "0.1.17"
weakdeps = ["Dates", "Test"]

    [deps.InverseFunctions.extensions]
    InverseFunctionsDatesExt = "Dates"
    InverseFunctionsTestExt = "Test"

[[deps.InvertedIndices]]
git-tree-sha1 = "6da3c4316095de0f5ee2ebd875df8721e7e0bdbe"
registries = "General"
uuid = "41ab1584-1d38-5bbf-9106-f11c6c58b48f"
version = "1.3.1"

[[deps.IrrationalConstants]]
git-tree-sha1 = "b2d91fe939cae05960e760110b328288867b5758"
registries = "General"
uuid = "92d709cd-6900-40b7-9082-c6be49f344b6"
version = "0.2.6"

[[deps.IteratorInterfaceExtensions]]
git-tree-sha1 = "a3f24677c21f5bbe9d2a714f95dcd58337fb2856"
registries = "General"
uuid = "82899510-4779-5014-852e-03e436cf321d"
version = "1.0.0"

[[deps.JLFzf]]
deps = ["REPL", "Random", "fzf_jll"]
git-tree-sha1 = "82f7acdc599b65e0f8ccd270ffa1467c21cb647b"
registries = "General"
uuid = "1019f520-868f-41f5-a6de-eb00f4b6a39c"
version = "0.1.11"

[[deps.JLLWrappers]]
deps = ["Artifacts", "Preferences"]
git-tree-sha1 = "7204148362dafe5fe6a273f855b8ccbe4df8173e"
registries = "General"
uuid = "692b3bcd-3c85-4b1f-b108-f13ce0eb3210"
version = "1.8.0"

[[deps.JSON]]
deps = ["Dates", "Logging", "Parsers", "PrecompileTools", "StructUtils", "UUIDs", "Unicode"]
git-tree-sha1 = "c89d196f5ffb64bfbf80985b699ea913b0d2c211"
registries = "General"
uuid = "682c06a0-de6a-54ab-a142-c8b1cf79cde6"
version = "1.6.1"

    [deps.JSON.extensions]
    JSONArrowExt = ["ArrowTypes"]

    [deps.JSON.weakdeps]
    ArrowTypes = "31f734f8-188a-4ce0-8406-c8a06bd891cd"

[[deps.JpegTurbo_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "037babc10853eeb8e585418922246cb97b8e5b74"
registries = "General"
uuid = "aacddb02-875f-59d6-b918-886e6ef4fbf8"
version = "3.2.0+1"

[[deps.JuliaSyntaxHighlighting]]
deps = ["StyledStrings"]
uuid = "ac6e5ff7-fb65-4e79-a425-ec3bc9c03011"
version = "1.12.0"

[[deps.LAME_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "059aabebaa7c82ccb853dd4a0ee9d17796f7e1bc"
registries = "General"
uuid = "c1c5ebd0-6772-5130-a774-d5fcae4a789d"
version = "3.100.3+0"

[[deps.LERC_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "39bca05343661c347aae0bca57a5994a0bf4f08d"
registries = "General"
uuid = "88015f11-f218-50d7-93a8-a6af411a945d"
version = "4.2.0+0"

[[deps.LLVMOpenMP_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "e5b100780d4d30d63b4618d7930d48af409c1772"
registries = "General"
uuid = "1d63c593-3942-5779-bab2-d838dc0a180e"
version = "23.1.1+0"

[[deps.LaTeXStrings]]
git-tree-sha1 = "f88f3ccef05a6a72a0cf0ed417c8fd68530f4ab2"
registries = "General"
uuid = "b964fa9f-0449-5b57-a5c2-d3ea65f4040f"
version = "1.4.1"

[[deps.Latexify]]
deps = ["Format", "Ghostscript_jll", "InteractiveUtils", "LaTeXStrings", "MacroTools", "Markdown", "OrderedCollections", "Requires"]
git-tree-sha1 = "df7566479bd64f20bd16b09960145e70160ffb3b"
registries = "General"
uuid = "23fbe1c1-3f47-55db-b15f-69d7ec21a316"
version = "0.16.12"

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
version = "8.18.0+1"

[[deps.LibGit2]]
deps = ["LibGit2_jll", "NetworkOptions", "Printf", "SHA"]
uuid = "76f85450-5226-5b5a-8eaa-529ad045b433"
version = "1.11.0"

[[deps.LibGit2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "PCRE2_jll", "Zlib_jll"]
uuid = "e37daf67-58a4-590a-8e99-b0245dd2ffc5"
version = "1.9.1+0"

[[deps.LibSSH2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl", "OpenSSL_jll", "Zlib_jll"]
uuid = "29816b5a-b9ab-546f-933c-edad1886dfa8"
version = "1.11.103+0"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.Libffi_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "c8da7e6a91781c41a863611c7e966098d783c57a"
registries = "General"
uuid = "e9f186c6-92d2-5b65-8a66-fee21dc1b490"
version = "3.4.7+0"

[[deps.Libglvnd_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll", "Xorg_libXext_jll"]
git-tree-sha1 = "d36c21b9e7c172a44a10484125024495e2625ac0"
registries = "General"
uuid = "7e76a0d4-f3c7-5321-8279-8d96eeed0f29"
version = "1.7.1+1"

[[deps.Libiconv_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "be484f5c92fad0bd8acfef35fe017900b0b73809"
registries = "General"
uuid = "94ce4f54-9a6c-5748-9c1c-f9c7231a4531"
version = "1.18.0+0"

[[deps.Libmount_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "cc3ad4faf30015a3e8094c9b5b7f19e85bdf2386"
registries = "General"
uuid = "4b2f31a3-9ecc-558c-b454-b3730dcb73e9"
version = "2.42.0+0"

[[deps.Libtiff_jll]]
deps = ["Artifacts", "JLLWrappers", "JpegTurbo_jll", "LERC_jll", "Libdl", "XZ_jll", "Zlib_jll", "Zstd_jll"]
git-tree-sha1 = "aebd334d06cee9f24cea70bd19a39749daf73881"
registries = "General"
uuid = "89763e89-9b03-5906-acba-b20f662cd828"
version = "4.7.3+0"

[[deps.Libuuid_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "d620582b1f0cbe2c72dd1d5bd195a9ce73370ab1"
registries = "General"
uuid = "38a345b3-de98-5d2b-a5d3-14cd9215e700"
version = "2.42.0+0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

[[deps.LogExpFunctions]]
deps = ["DocStringExtensions", "IrrationalConstants", "LinearAlgebra"]
git-tree-sha1 = "bba2d9aa057d8f126415de240573e86a8f39d2a1"
registries = "General"
uuid = "2ab3a3ac-af41-5b50-aa03-7779005ae688"
version = "1.0.1"

    [deps.LogExpFunctions.extensions]
    LogExpFunctionsChainRulesCoreExt = "ChainRulesCore"
    LogExpFunctionsChangesOfVariablesExt = "ChangesOfVariables"
    LogExpFunctionsInverseFunctionsExt = "InverseFunctions"

    [deps.LogExpFunctions.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    ChangesOfVariables = "9e997f8a-9a97-42d5-a9f1-ce6bfc15e2c0"
    InverseFunctions = "3587e190-3f89-42d0-90ee-14403ec27112"

[[deps.Logging]]
uuid = "56ddb016-857b-54e1-b83d-db4d58db5568"
version = "1.11.0"

[[deps.LoggingExtras]]
deps = ["Dates", "Logging"]
git-tree-sha1 = "f00544d95982ea270145636c181ceda21c4e2575"
registries = "General"
uuid = "e6f89c97-d47a-5376-807f-9c37f3926c36"
version = "1.2.0"

[[deps.LsqFit]]
deps = ["Distributions", "ForwardDiff", "LinearAlgebra", "NLSolversBase", "Printf", "StatsAPI"]
git-tree-sha1 = "f386224fa41af0c27f45e2f9a8f323e538143b43"
registries = "General"
uuid = "2fda8390-95c7-5789-9bda-21331edee243"
version = "0.15.1"

[[deps.MIMEs]]
git-tree-sha1 = "c64d943587f7187e751162b3b84445bbbd79f691"
registries = "General"
uuid = "6c6e2e6c-3030-632d-7369-2d6c69616d65"
version = "1.1.0"

[[deps.MacroTools]]
git-tree-sha1 = "1e0228a030642014fe5cfe68c2c0a818f9e3f522"
registries = "General"
uuid = "1914dd2f-81c6-5fcd-8719-6d5c9610ff09"
version = "0.5.16"

[[deps.Markdown]]
deps = ["Base64", "JuliaSyntaxHighlighting", "StyledStrings"]
uuid = "d6f4376e-aef5-505a-96c1-9c027394607a"
version = "1.11.0"

[[deps.MbedTLS]]
deps = ["Dates", "MbedTLS_jll", "MozillaCACerts_jll", "NetworkOptions", "Random", "Sockets"]
git-tree-sha1 = "8785729fa736197687541f7053f6d8ab7fc44f92"
registries = "General"
uuid = "739be429-bea8-5141-9913-cc70e7f3736d"
version = "1.1.10"

[[deps.MbedTLS_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "ff69a2b1330bcb730b9ac1ab7dd680176f5896b8"
registries = "General"
uuid = "c8ffd9c3-330d-5841-b78e-0817d7145fa1"
version = "2.28.1010+0"

[[deps.Measures]]
git-tree-sha1 = "b513cedd20d9c914783d8ad83d08120702bf2c77"
registries = "General"
uuid = "442fdcdd-2543-5da2-b0f3-8c86c306513e"
version = "0.3.3"

[[deps.Missings]]
deps = ["DataAPI"]
git-tree-sha1 = "ec4f7fbeab05d7747bdf98eb74d130a2a2ed298d"
registries = "General"
uuid = "e1d29d7a-bbdc-5cf2-9ac0-f12de2c33e28"
version = "1.2.0"

[[deps.Mmap]]
uuid = "a63ad114-7e13-5084-954f-fe012c677804"
version = "1.11.0"

[[deps.MozillaCACerts_jll]]
uuid = "14a3606d-f60d-562e-9121-12d972cd8159"
version = "2026.8.13"

[[deps.NLSolversBase]]
deps = ["ADTypes", "DifferentiationInterface", "Distributed", "FiniteDiff", "ForwardDiff"]
git-tree-sha1 = "25a6638571a902ecfb1ae2a18fc1575f86b1d4df"
registries = "General"
uuid = "d41bc354-129a-5804-8e4c-c37616107c6c"
version = "7.10.0"

[[deps.NaNMath]]
deps = ["OpenLibm_jll"]
git-tree-sha1 = "dbd2e8cd2c1c27f0b584f6661b4309609c5a685e"
registries = "General"
uuid = "77ba4419-2d1f-58cd-9bb1-8ffee604a2e3"
version = "1.1.4"

[[deps.NetworkOptions]]
uuid = "ca575930-c2e3-43a9-ace4-1e988b2c1908"
version = "1.3.0"

[[deps.Ogg_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "b6aa4566bb7ae78498a5e68943863fa8b5231b59"
registries = "General"
uuid = "e7412a2a-1a6e-54c0-be00-318e2571c051"
version = "1.3.6+0"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.30+0"

[[deps.OpenLibm_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "05823500-19ac-5b8b-9628-191a04bc5112"
version = "0.8.7+0"

[[deps.OpenSSL]]
deps = ["BitFlags", "Dates", "MozillaCACerts_jll", "NetworkOptions", "OpenSSL_jll", "Sockets"]
git-tree-sha1 = "1d1aaa7d449b58415f97d2839c318b70ffb525a0"
registries = "General"
uuid = "4d8831e6-92b7-49fb-bdf8-b643e874388c"
version = "1.6.1"

[[deps.OpenSSL_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "458c3c95-2e84-50aa-8efc-19380b2a3a95"
version = "3.5.6+0"

[[deps.OpenSpecFun_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "JLLWrappers", "Libdl"]
git-tree-sha1 = "1346c9208249809840c91b26703912dff463d335"
registries = "General"
uuid = "efe28fd5-8261-553b-a9e1-b2916fc3738e"
version = "0.5.6+0"

[[deps.Opus_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "e2bb57a313a74b8104064b7efd01406c0a50d2ff"
registries = "General"
uuid = "91d4177d-7536-5919-b921-800302f37372"
version = "1.6.1+0"

[[deps.OrderedCollections]]
git-tree-sha1 = "05f45c2e0de6259db764adbfd2f1dc6d3f8de13c"
registries = "General"
uuid = "bac558e1-5e72-5ebc-8fee-abe8a469f55d"
version = "2.0.1"

[[deps.PCRE2_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "efcefdf7-47ab-520b-bdef-62a2eaa19f15"
version = "10.46.0+0"

[[deps.PDMats]]
deps = ["LinearAlgebra", "SparseArrays", "SuiteSparse"]
git-tree-sha1 = "123266c25174ef6c8d4718920abc206452cf8de6"
registries = "General"
uuid = "90014a1f-27ba-587c-ab20-58faa44d9150"
version = "0.11.41"
weakdeps = ["StatsBase"]

    [deps.PDMats.extensions]
    StatsBaseExt = "StatsBase"

[[deps.Pango_jll]]
deps = ["Artifacts", "Cairo_jll", "Fontconfig_jll", "FreeType2_jll", "FriBidi_jll", "Glib_jll", "HarfBuzz_jll", "JLLWrappers", "Libdl"]
git-tree-sha1 = "1912a9f1b9ca55005b03ba075f8e19993583e237"
registries = "General"
uuid = "36c8627f-9965-5494-a995-c6b170f724f3"
version = "1.58.2+0"

[[deps.Parameters]]
deps = ["OrderedCollections", "UnPack"]
git-tree-sha1 = "0ed04c372da78ff5b98e35e3bd4f4ca9931299cc"
registries = "General"
uuid = "d96e819e-fc66-5662-9728-84c9c7592b0a"
version = "0.13.1"

[[deps.Parsers]]
deps = ["Dates", "PrecompileTools", "UUIDs"]
git-tree-sha1 = "468dbe2b510c876dc091b2c74ed52c7c34f48b9b"
registries = "General"
uuid = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"
version = "2.8.5"

[[deps.Pixman_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "JLLWrappers", "LLVMOpenMP_jll", "Libdl"]
git-tree-sha1 = "e4a6721aa89e62e5d4217c0b21bd714263779dda"
registries = "General"
uuid = "30392449-352a-5448-841d-b1acce4e97dc"
version = "0.46.4+0"

[[deps.Pkg]]
deps = ["Artifacts", "Dates", "Downloads", "FileWatching", "LibGit2", "Libdl", "Logging", "Markdown", "Printf", "Random", "SHA", "TOML", "Tar", "UUIDs", "Zstd_jll", "p7zip_jll"]
uuid = "44cfe95a-1eb2-52ea-b672-e2afdf69b78f"
version = "1.13.0"
weakdeps = ["REPL"]

    [deps.Pkg.extensions]
    REPLExt = "REPL"

[[deps.PlotThemes]]
deps = ["PlotUtils", "Statistics"]
git-tree-sha1 = "41031ef3a1be6f5bbbf3e8073f210556daeae5ca"
registries = "General"
uuid = "ccf2f8ad-2431-5c83-bf29-c5338b663b6a"
version = "3.3.0"

[[deps.PlotUtils]]
deps = ["ColorSchemes", "Colors", "Dates", "PrecompileTools", "Printf", "Random", "Reexport", "StableRNGs", "Statistics"]
git-tree-sha1 = "26ca162858917496748aad52bb5d3be4d26a228a"
registries = "General"
uuid = "995b91a9-d308-5afd-9ec6-746e21dbc043"
version = "1.4.4"

[[deps.Plots]]
deps = ["Base64", "Contour", "Dates", "Downloads", "FFMPEG", "FixedPointNumbers", "GR", "JLFzf", "JSON", "LaTeXStrings", "Latexify", "LinearAlgebra", "Measures", "NaNMath", "Pkg", "PlotThemes", "PlotUtils", "PrecompileTools", "Printf", "REPL", "Random", "RecipesBase", "RecipesPipeline", "Reexport", "RelocatableFolders", "Requires", "Scratch", "Showoff", "SparseArrays", "Statistics", "StatsBase", "TOML", "UUIDs", "UnicodeFun", "Unzip"]
git-tree-sha1 = "83bd514e8ff16b5858ac54c53fa0bcf6002a3b00"
registries = "General"
uuid = "91a5bcdd-55d7-5caf-9e0b-520d859cae80"
version = "1.41.7"

    [deps.Plots.extensions]
    FileIOExt = "FileIO"
    GeometryBasicsExt = "GeometryBasics"
    IJuliaExt = "IJulia"
    ImageInTerminalExt = "ImageInTerminal"
    UnitfulExt = "Unitful"

    [deps.Plots.weakdeps]
    FileIO = "5789e2e9-d7fb-5bc7-8068-2c6fae9b9549"
    GeometryBasics = "5c1252a2-5f33-56bf-86c9-59e7332b4326"
    IJulia = "7073ff75-c697-5162-941a-fcdaad2a7d2a"
    ImageInTerminal = "d8c32880-2388-543b-8c61-d9f865259254"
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

[[deps.PooledArrays]]
deps = ["DataAPI", "Future"]
git-tree-sha1 = "36d8b4b899628fb92c2749eb488d884a926614d3"
registries = "General"
uuid = "2dfb63ee-cc39-5dd5-95bd-886bf059d720"
version = "1.4.3"

[[deps.PrecompileTools]]
deps = ["Preferences"]
git-tree-sha1 = "edbeefc7a4889f528644251bdb5fc9ab5348bc2c"
registries = "General"
uuid = "aea7be01-6a6a-4083-8856-8a6e6704d82a"
version = "1.3.4"

[[deps.Preferences]]
deps = ["TOML"]
git-tree-sha1 = "8b770b60760d4451834fe79dd483e318eee709c4"
registries = "General"
uuid = "21216c6a-2e73-6563-6e65-726566657250"
version = "1.5.2"

[[deps.PrettyTables]]
deps = ["Crayons", "LaTeXStrings", "Markdown", "PrecompileTools", "Printf", "Reexport", "StringManipulation", "Tables"]
git-tree-sha1 = "1101cd475833706e4d0e7b122218257178f48f34"
registries = "General"
uuid = "08abe8d2-0d0c-5749-adfa-8a2ac140af0d"
version = "2.4.0"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.PtrArrays]]
git-tree-sha1 = "4fbbafbc6251b883f4d2705356f3641f3652a7fe"
registries = "General"
uuid = "43287f4e-b6f4-7ad1-bb20-aadabca52c3d"
version = "1.4.0"

[[deps.Qt6Base_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Fontconfig_jll", "Glib_jll", "JLLWrappers", "Libdl", "Libglvnd_jll", "OpenSSL_jll", "Vulkan_Loader_jll", "Xorg_libSM_jll", "Xorg_libXext_jll", "Xorg_libXrender_jll", "Xorg_libxcb_jll", "Xorg_xcb_util_cursor_jll", "Xorg_xcb_util_image_jll", "Xorg_xcb_util_keysyms_jll", "Xorg_xcb_util_renderutil_jll", "Xorg_xcb_util_wm_jll", "Zlib_jll", "libinput_jll", "xkbcommon_jll"]
git-tree-sha1 = "144895f6166994730ee7ff8113b981fc360638f1"
registries = "General"
uuid = "c0090381-4147-56d7-9ebc-da0b1113ec56"
version = "6.10.2+2"

[[deps.Qt6Declarative_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Qt6Base_jll", "Qt6ShaderTools_jll", "Qt6Svg_jll"]
git-tree-sha1 = "159d253ab126d5b29230cf53521899bea4ef4648"
registries = "General"
uuid = "629bc702-f1f5-5709-abd5-49b8460ea067"
version = "6.10.2+2"

[[deps.Qt6ShaderTools_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Qt6Base_jll"]
git-tree-sha1 = "4d85eedf69d875982c46643f6b4f66919d7e157b"
registries = "General"
uuid = "ce943373-25bb-56aa-8eca-768745ed7b5a"
version = "6.10.2+1"

[[deps.Qt6Svg_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Qt6Base_jll"]
git-tree-sha1 = "81587ff5ff25a4e1115ce191e36285ede0334c9d"
registries = "General"
uuid = "6de9746b-f93d-5813-b365-ba18ad4a9cf3"
version = "6.10.2+0"

[[deps.Qt6Wayland_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Qt6Base_jll", "Qt6Declarative_jll"]
git-tree-sha1 = "672c938b4b4e3e0169a07a5f227029d4905456f2"
registries = "General"
uuid = "e99dba38-086e-5de3-a5b1-6e4c66e897c3"
version = "6.10.2+1"

[[deps.QuadGK]]
deps = ["DataStructures", "LinearAlgebra"]
git-tree-sha1 = "5e8e8b0ab68215d7a2b14b9921a946fee794749e"
registries = "General"
uuid = "1fd47b50-473d-5c70-9696-f719f8f3bcdc"
version = "2.11.3"

    [deps.QuadGK.extensions]
    QuadGKEnzymeExt = "Enzyme"

    [deps.QuadGK.weakdeps]
    Enzyme = "7da242da-08ed-463a-9acd-ee780be4f1d9"

[[deps.REPL]]
deps = ["Base64", "Dates", "FileWatching", "InteractiveUtils", "JuliaSyntaxHighlighting", "Markdown", "Sockets", "StyledStrings", "Unicode"]
uuid = "3fa0cd96-eef1-5676-8a61-b3b8758bbffb"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.RecipesBase]]
deps = ["PrecompileTools"]
git-tree-sha1 = "5c3d09cc4f31f5fc6af001c250bf1278733100ff"
registries = "General"
uuid = "3cdcf5f2-1ef4-517c-9805-6587b60abb01"
version = "1.3.4"

[[deps.RecipesPipeline]]
deps = ["Dates", "NaNMath", "PlotUtils", "PrecompileTools", "RecipesBase"]
git-tree-sha1 = "45cf9fd0ca5839d06ef333c8201714e888486342"
registries = "General"
uuid = "01d81517-befc-4cb6-b9ec-a95719d0359c"
version = "0.6.12"

[[deps.Reexport]]
git-tree-sha1 = "45e428421666073eab6f2da5c9d310d99bb12f9b"
registries = "General"
uuid = "189a3867-3050-52da-a836-e630ba90ab69"
version = "1.2.2"

[[deps.RelocatableFolders]]
deps = ["SHA", "Scratch"]
git-tree-sha1 = "ffdaf70d81cf6ff22c2b6e733c900c3321cab864"
registries = "General"
uuid = "05181044-ff0b-4ac5-8273-598c1e38db00"
version = "1.0.1"

[[deps.Requires]]
deps = ["UUIDs"]
git-tree-sha1 = "62389eeff14780bfe55195b7204c0d8738436d64"
registries = "General"
uuid = "ae029012-a4dd-5104-9daa-d747884805df"
version = "1.3.1"

[[deps.Rmath]]
deps = ["Random", "Rmath_jll"]
git-tree-sha1 = "5b3d50eb374cea306873b371d3f8d3915a018f0b"
registries = "General"
uuid = "79098fc4-a85e-5d69-aa6a-4863f24498fa"
version = "0.9.0"

[[deps.Rmath_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "6d40b2fe70437b01397d2a4d5b020008da4e7019"
registries = "General"
uuid = "f50d1b31-88e8-58de-be2c-1cc44531875f"
version = "0.5.2+0"

[[deps.Roots]]
deps = ["Accessors", "CommonSolve", "Printf"]
git-tree-sha1 = "4db094d5e079abbda658acfe1c4d098430417717"
registries = "General"
uuid = "f2b01f46-fcfa-551c-844a-d8ac1e96c665"
version = "3.0.8"

    [deps.Roots.extensions]
    RootsChainRulesCoreExt = "ChainRulesCore"
    RootsForwardDiffExt = "ForwardDiff"
    RootsIntervalRootFindingExt = "IntervalRootFinding"
    RootsSymPyExt = "SymPy"
    RootsSymPyPythonCallExt = "SymPyPythonCall"
    RootsUnitfulExt = "Unitful"

    [deps.Roots.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    ForwardDiff = "f6369f11-7733-5829-9624-2563aa707210"
    IntervalRootFinding = "d2bf35a9-74e0-55ec-b149-d360ff49b807"
    SymPy = "24249f21-da20-56a4-8eb1-6a02cf4ae2e6"
    SymPyPythonCall = "bc8888f7-b21e-4b7c-a06a-5d9c9496438c"
    Unitful = "1986cc42-f94f-5a68-af5c-568840ba703d"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "1.0.0"

[[deps.Scratch]]
deps = ["Dates"]
git-tree-sha1 = "9b81b8393e50b7d4e6d0a9f14e192294d3b7c109"
registries = "General"
uuid = "6c6a2e73-6563-6170-7368-637461726353"
version = "1.3.0"

[[deps.SentinelArrays]]
deps = ["Dates", "Random"]
git-tree-sha1 = "712fb0231ee6f9120e005ccd56297abbc053e7e0"
registries = "General"
uuid = "91c51154-3ec4-41a3-a24f-3f23e20d615c"
version = "1.4.8"

[[deps.Serialization]]
uuid = "9e88b42a-f829-5b0c-bbe9-9e923198166b"
version = "1.11.0"

[[deps.Setfield]]
deps = ["ConstructionBase", "Future", "MacroTools", "StaticArraysCore"]
git-tree-sha1 = "c5391c6ace3bc430ca630251d02ea9687169ca68"
registries = "General"
uuid = "efcf1570-3423-57d1-acb7-fd33fddbac46"
version = "1.1.2"

[[deps.Showoff]]
deps = ["Dates"]
git-tree-sha1 = "8238217340ad0aaabe11afe39c1098b5bc9f4c8e"
registries = "General"
uuid = "992d4aef-0814-514b-bc4d-f2e9a6c4116f"
version = "1.1.1"

[[deps.SimpleBufferStream]]
git-tree-sha1 = "f305871d2f381d21527c770d4788c06c097c9bc1"
registries = "General"
uuid = "777ac1f9-54b0-4bf8-805c-2214025038e7"
version = "1.2.0"

[[deps.Sockets]]
uuid = "6462fe0b-24de-5631-8697-dd941f90decc"
version = "1.11.0"

[[deps.SortingAlgorithms]]
deps = ["DataStructures"]
git-tree-sha1 = "13cd91cc9be159e3f4d95b857fa2aa383b53772a"
registries = "General"
uuid = "a2af1166-a08f-5f64-846c-94a0d3cef48c"
version = "1.2.3"

[[deps.SparseArrays]]
deps = ["Libdl", "LinearAlgebra", "Random", "Serialization", "SuiteSparse_jll"]
uuid = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"
version = "1.13.0"

[[deps.SpecialFunctions]]
deps = ["IrrationalConstants", "LogExpFunctions", "OpenLibm_jll", "OpenSpecFun_jll"]
git-tree-sha1 = "429071b23f4c9a13fb6582f807cc2ef454082408"
registries = "General"
uuid = "276daf66-3868-5448-9aa4-cd146d93841b"
version = "2.9.0"

    [deps.SpecialFunctions.extensions]
    SpecialFunctionsChainRulesCoreExt = "ChainRulesCore"

    [deps.SpecialFunctions.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"

[[deps.StableRNGs]]
deps = ["Random"]
git-tree-sha1 = "4f96c596b8c8258cc7d3b19797854d368f243ddc"
registries = "General"
uuid = "860ef19b-820b-49d6-a774-d7a799459cd3"
version = "1.0.4"

[[deps.StaticArraysCore]]
git-tree-sha1 = "6ab403037779dae8c514bad259f32a447262455a"
registries = "General"
uuid = "1e83bf80-4336-4d27-bf5d-d5a4f845583c"
version = "1.4.4"

[[deps.Statistics]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "e2b53ce13a53367e96601081e33d34746b571bad"
registries = "General"
uuid = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"
version = "1.11.5"
weakdeps = ["SparseArrays"]

    [deps.Statistics.extensions]
    SparseArraysExt = ["SparseArrays"]

[[deps.StatsAPI]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "178ed29fd5b2a2cfc3bd31c13375ae925623ff36"
registries = "General"
uuid = "82ae8749-77ed-4fe6-ae5f-f523153014b0"
version = "1.8.0"

[[deps.StatsBase]]
deps = ["AliasTables", "DataAPI", "DataStructures", "IrrationalConstants", "LinearAlgebra", "LogExpFunctions", "Missings", "Printf", "Random", "SortingAlgorithms", "SparseArrays", "Statistics", "StatsAPI"]
git-tree-sha1 = "adb9da019510162e67a4493fc235c23203d8b09e"
registries = "General"
uuid = "2913bbd2-ae8a-5f71-8c99-4fb6c76f3a91"
version = "0.34.13"

[[deps.StatsFuns]]
deps = ["HypergeometricFunctions", "IrrationalConstants", "LogExpFunctions", "Reexport", "Rmath", "SpecialFunctions"]
git-tree-sha1 = "91a5737baed20ee31f3faea0e51f57461f6a689e"
registries = "General"
uuid = "4c63d2b9-4356-54db-8cca-17b64c39e42c"
version = "2.2.1"

    [deps.StatsFuns.extensions]
    StatsFunsChainRulesCoreExt = "ChainRulesCore"
    StatsFunsInverseFunctionsExt = "InverseFunctions"

    [deps.StatsFuns.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    InverseFunctions = "3587e190-3f89-42d0-90ee-14403ec27112"

[[deps.StringManipulation]]
deps = ["PrecompileTools"]
git-tree-sha1 = "d05693d339e37d6ab134c5ab53c29fce5ee5d7d5"
registries = "General"
uuid = "892a3eda-7b42-436c-8928-eab12a02cf0e"
version = "0.4.4"

[[deps.StructUtils]]
deps = ["Dates", "UUIDs"]
git-tree-sha1 = "2d0fc55c61321ba245c47be599570d11bac50303"
registries = "General"
uuid = "ec057cc2-7a8d-4b58-b3b3-92acb9f63b42"
version = "2.8.5"

    [deps.StructUtils.extensions]
    StructUtilsMeasurementsExt = ["Measurements"]
    StructUtilsStaticArraysCoreExt = ["StaticArraysCore"]
    StructUtilsTablesExt = ["Tables"]

    [deps.StructUtils.weakdeps]
    Measurements = "eff96d63-e80a-5855-80a2-b1b0885c5ab7"
    StaticArraysCore = "1e83bf80-4336-4d27-bf5d-d5a4f845583c"
    Tables = "bd369af6-aec1-5ad0-b16a-f7cc5008161c"

[[deps.StyledStrings]]
uuid = "f489334b-da3d-4c2e-b8f0-e476e12c162b"
version = "1.11.0"

[[deps.SuiteSparse]]
deps = ["Libdl", "LinearAlgebra", "Serialization", "SparseArrays"]
uuid = "4607b0f0-06f3-5cda-b6b1-a6196a1729e9"

[[deps.SuiteSparse_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl", "libblastrampoline_jll"]
uuid = "bea87d4a-7f5b-5778-9afe-8cc45184846c"
version = "7.10.1+0"

[[deps.TOML]]
deps = ["Dates"]
uuid = "fa267f1f-6049-4f14-aa54-33bafae1ed76"
version = "1.0.3"

[[deps.TableTraits]]
deps = ["IteratorInterfaceExtensions"]
git-tree-sha1 = "c06b2f539df1c6efa794486abfb6ed2022561a39"
registries = "General"
uuid = "3783bdb8-4a98-5b6b-af9a-565f29a5fe9c"
version = "1.0.1"

[[deps.Tables]]
deps = ["DataAPI", "DataValueInterfaces", "IteratorInterfaceExtensions", "OrderedCollections", "TableTraits"]
git-tree-sha1 = "a94d9bdda1b7bed0046cea645639ab3f62196fac"
registries = "General"
uuid = "bd369af6-aec1-5ad0-b16a-f7cc5008161c"
version = "1.14.0"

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

[[deps.TestItems]]
git-tree-sha1 = "42fd9023fef18b9b78c8343a4e2f3813ffbcefcb"
registries = "General"
uuid = "1c621080-faea-4a02-84b6-bbd5e436b8fe"
version = "1.0.0"

[[deps.TranscodingStreams]]
git-tree-sha1 = "0c45878dcfdcfa8480052b6ab162cdd138781742"
registries = "General"
uuid = "3bb67fe8-82b1-5028-8e26-92a6c54297fa"
version = "0.11.3"

[[deps.Tricks]]
git-tree-sha1 = "311349fd1c93a31f783f977a71e8b062a57d4101"
registries = "General"
uuid = "410a4b4d-49e4-4fbc-ab6d-cb71b17b3775"
version = "0.1.13"

[[deps.URIs]]
git-tree-sha1 = "908fec9df6c5de98548ead82a468c95ccf6cd263"
registries = "General"
uuid = "5c2747f8-b7ea-4ff2-ba2e-563bfd36b1d4"
version = "1.7.0"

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

[[deps.UnicodeFun]]
deps = ["REPL"]
git-tree-sha1 = "53915e50200959667e78a92a418594b428dffddf"
registries = "General"
uuid = "1cfade01-22cf-5700-b092-accc4b62d6e1"
version = "0.4.1"

[[deps.Unitful]]
deps = ["Dates", "LinearAlgebra", "Random"]
git-tree-sha1 = "c25751629f5baaa27fef307f96536db62e1d754e"
registries = "General"
uuid = "1986cc42-f94f-5a68-af5c-568840ba703d"
version = "1.27.0"
weakdeps = ["ConstructionBase", "ForwardDiff", "InverseFunctions", "LaTeXStrings", "Latexify", "NaNMath", "Printf"]

    [deps.Unitful.extensions]
    ConstructionBaseUnitfulExt = "ConstructionBase"
    ForwardDiffExt = "ForwardDiff"
    InverseFunctionsUnitfulExt = "InverseFunctions"
    LatexifyExt = ["Latexify", "LaTeXStrings"]
    NaNMathExt = "NaNMath"
    PrintfExt = "Printf"

[[deps.Unzip]]
git-tree-sha1 = "ca0969166a028236229f63514992fc073799bb78"
registries = "General"
uuid = "41fe7b60-77ed-43a1-b4f0-825fd5a5650d"
version = "0.2.0"

[[deps.Vulkan_Loader_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Wayland_jll", "Xorg_libX11_jll", "Xorg_libXrandr_jll", "xkbcommon_jll"]
git-tree-sha1 = "2f0486047a07670caad3a81a075d2e518acc5c59"
registries = "General"
uuid = "a44049a8-05dd-5a78-86c9-5fde0876e88c"
version = "1.3.243+0"

[[deps.Wayland_jll]]
deps = ["Artifacts", "EpollShim_jll", "Expat_jll", "JLLWrappers", "Libdl", "Libffi_jll"]
git-tree-sha1 = "96478df35bbc2f3e1e791bc7a3d0eeee559e60e9"
registries = "General"
uuid = "a2964d1f-97da-50d4-b82a-358c7fce9d89"
version = "1.24.0+0"

[[deps.WeakRefStrings]]
deps = ["DataAPI", "InlineStrings", "Parsers"]
git-tree-sha1 = "b1be2855ed9ed8eac54e5caff2afcdb442d52c23"
registries = "General"
uuid = "ea10d353-3f73-51f8-a26c-33c1cb351aa5"
version = "1.4.2"

[[deps.WorkerUtilities]]
git-tree-sha1 = "cd1659ba0d57b71a464a29e64dbc67cfe83d54e7"
registries = "General"
uuid = "76eceee3-57b5-4d4a-8e66-0e911cebbf60"
version = "1.6.1"

[[deps.XZ_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "e52eca002a11c30a858185efdfb15311e1c7a6bf"
registries = "General"
uuid = "ffd25f8a-64ca-5728-b0f7-c24cf3aae800"
version = "5.8.4+0"

[[deps.Xorg_libICE_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "a3ea76ee3f4facd7a64684f9af25310825ee3668"
registries = "General"
uuid = "f67eecfb-183a-506d-b269-f58e52b52d7c"
version = "1.1.2+0"

[[deps.Xorg_libSM_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libICE_jll"]
git-tree-sha1 = "9c7ad99c629a44f81e7799eb05ec2746abb5d588"
registries = "General"
uuid = "c834827a-8449-5923-a945-d239c165b7dd"
version = "1.2.6+0"

[[deps.Xorg_libX11_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libxcb_jll", "Xorg_xtrans_jll"]
git-tree-sha1 = "808090ede1d41644447dd5cbafced4731c56bd2f"
registries = "General"
uuid = "4f6342f7-b3d2-589e-9d20-edeb45f2b2bc"
version = "1.8.13+0"

[[deps.Xorg_libXau_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "aa1261ebbac3ccc8d16558ae6799524c450ed16b"
registries = "General"
uuid = "0c0b7dd1-d40b-584c-a123-a41640f87eec"
version = "1.0.13+0"

[[deps.Xorg_libXcursor_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libXfixes_jll", "Xorg_libXrender_jll"]
git-tree-sha1 = "6c74ca84bbabc18c4547014765d194ff0b4dc9da"
registries = "General"
uuid = "935fb764-8cf2-53bf-bb30-45bb1f8bf724"
version = "1.2.4+0"

[[deps.Xorg_libXdmcp_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "52858d64353db33a56e13c341d7bf44cd0d7b309"
registries = "General"
uuid = "a3789734-cfe1-5b06-b2d0-1dd0d9d62d05"
version = "1.1.6+0"

[[deps.Xorg_libXext_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll"]
git-tree-sha1 = "1a4a26870bf1e5d26cd585e38038d399d7e65706"
registries = "General"
uuid = "1082639a-0dae-5f34-9b06-72781eeb8cb3"
version = "1.3.8+0"

[[deps.Xorg_libXfixes_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll"]
git-tree-sha1 = "75e00946e43621e09d431d9b95818ee751e6b2ef"
registries = "General"
uuid = "d091e8ba-531a-589c-9de9-94069b037ed8"
version = "6.0.2+0"

[[deps.Xorg_libXi_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libXext_jll", "Xorg_libXfixes_jll"]
git-tree-sha1 = "dcb316b3ce0941f195537dda56bea4517fcd3ff5"
registries = "General"
uuid = "a51aa0fd-4e3c-5386-b890-e753decda492"
version = "1.8.4+0"

[[deps.Xorg_libXinerama_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libXext_jll"]
git-tree-sha1 = "0ba01bc7396896a4ace8aab67db31403c71628f4"
registries = "General"
uuid = "d1454406-59df-5ea1-beac-c340f2130bc3"
version = "1.1.7+0"

[[deps.Xorg_libXrandr_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libXext_jll", "Xorg_libXrender_jll"]
git-tree-sha1 = "6c174ef70c96c76f4c3f4d3cfbe09d018bcd1b53"
registries = "General"
uuid = "ec84b674-ba8e-5d96-8ba1-2a689ba10484"
version = "1.5.6+0"

[[deps.Xorg_libXrender_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll"]
git-tree-sha1 = "7ed9347888fac59a618302ee38216dd0379c480d"
registries = "General"
uuid = "ea2f1a96-1ddc-540d-b46f-429655e07cfa"
version = "0.9.12+0"

[[deps.Xorg_libpciaccess_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Zlib_jll"]
git-tree-sha1 = "58972370b81423fc546c56a60ed1a009450177c3"
registries = "General"
uuid = "a65dc6b1-eb27-53a1-bb3e-dea574b5389e"
version = "0.19.0+0"

[[deps.Xorg_libxcb_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libXau_jll", "Xorg_libXdmcp_jll"]
git-tree-sha1 = "bfcaf7ec088eaba362093393fe11aa141fa15422"
registries = "General"
uuid = "c7cfdc94-dc32-55de-ac96-5a1b8d977c5b"
version = "1.17.1+0"

[[deps.Xorg_libxkbfile_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll"]
git-tree-sha1 = "ed756a03e95fff88d8f738ebc2849431bdd4fd1a"
registries = "General"
uuid = "cc61e674-0454-545c-8b26-ed2c68acab7a"
version = "1.2.0+0"

[[deps.Xorg_xcb_util_cursor_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xcb_util_image_jll", "Xorg_xcb_util_jll", "Xorg_xcb_util_renderutil_jll"]
git-tree-sha1 = "9750dc53819eba4e9a20be42349a6d3b86c7cdf8"
registries = "General"
uuid = "e920d4aa-a673-5f3a-b3d7-f755a4d47c43"
version = "0.1.6+0"

[[deps.Xorg_xcb_util_image_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xcb_util_jll"]
git-tree-sha1 = "f4fc02e384b74418679983a97385644b67e1263b"
registries = "General"
uuid = "12413925-8142-5f55-bb0e-6d7ca50bb09b"
version = "0.4.1+0"

[[deps.Xorg_xcb_util_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libxcb_jll"]
git-tree-sha1 = "68da27247e7d8d8dafd1fcf0c3654ad6506f5f97"
registries = "General"
uuid = "2def613f-5ad1-5310-b15b-b15d46f528f5"
version = "0.4.1+0"

[[deps.Xorg_xcb_util_keysyms_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xcb_util_jll"]
git-tree-sha1 = "44ec54b0e2acd408b0fb361e1e9244c60c9c3dd4"
registries = "General"
uuid = "975044d2-76e6-5fbe-bf08-97ce7c6574c7"
version = "0.4.1+0"

[[deps.Xorg_xcb_util_renderutil_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xcb_util_jll"]
git-tree-sha1 = "5b0263b6d080716a02544c55fdff2c8d7f9a16a0"
registries = "General"
uuid = "0d47668e-0667-5a69-a72c-f761630bfb7e"
version = "0.3.10+0"

[[deps.Xorg_xcb_util_wm_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xcb_util_jll"]
git-tree-sha1 = "f233c83cad1fa0e70b7771e0e21b061a116f2763"
registries = "General"
uuid = "c22f9ab0-d5fe-5066-847c-f4bb1cd4e361"
version = "0.4.2+0"

[[deps.Xorg_xkbcomp_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libxkbfile_jll"]
git-tree-sha1 = "801a858fc9fb90c11ffddee1801bb06a738bda9b"
registries = "General"
uuid = "35661453-b289-5fab-8a00-3d9160c6a3a4"
version = "1.4.7+0"

[[deps.Xorg_xkeyboard_config_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_xkbcomp_jll"]
git-tree-sha1 = "2e59214e017a55cb87474a00fa76035c82ac0e17"
registries = "General"
uuid = "33bec58e-1273-512f-9401-5d533626f822"
version = "2.47.0+2"

[[deps.Xorg_xtrans_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "a63799ff68005991f9d9491b6e95bd3478d783cb"
registries = "General"
uuid = "c5fb5394-a638-5e4d-96e5-b29de1b5cf10"
version = "1.6.0+0"

[[deps.Zlib_jll]]
deps = ["Libdl"]
uuid = "83775a58-1f1d-513f-b197-d71354ab007a"
version = "1.3.1+2"

[[deps.Zstd_jll]]
deps = ["CompilerSupportLibraries_jll", "Libdl"]
uuid = "3161d3a3-bdf6-5164-811a-617609db77b4"
version = "1.5.7+1"

[[deps.eudev_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "c3b0e6196d50eab0c5ed34021aaa0bb463489510"
registries = "General"
uuid = "35ca27e7-8b34-5b7f-bca9-bdc33f59eb06"
version = "3.2.14+0"

[[deps.fzf_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "b6a34e0e0960190ac2a4363a1bd003504772d631"
registries = "General"
uuid = "214eeab7-80f7-51ab-84ad-2988db7cef09"
version = "0.61.1+0"

[[deps.libaom_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "ef17c47d22224aaecc76e597ab21a072e025cf7b"
registries = "General"
uuid = "a4ae2306-e953-59d6-aa16-d00cac43593b"
version = "3.14.1+0"

[[deps.libass_jll]]
deps = ["Artifacts", "Bzip2_jll", "FreeType2_jll", "FriBidi_jll", "HarfBuzz_jll", "JLLWrappers", "Libdl", "Zlib_jll"]
git-tree-sha1 = "cb007192783c56d8249db4cf0e3495001edfe414"
registries = "General"
uuid = "0ac62f75-1d6f-5e53-bd7c-93b484bb37c0"
version = "0.17.5+0"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[[deps.libdecor_jll]]
deps = ["Artifacts", "Dbus_jll", "JLLWrappers", "Libdl", "Libglvnd_jll", "Pango_jll", "Wayland_jll", "xkbcommon_jll"]
git-tree-sha1 = "9bf7903af251d2050b467f76bdbe57ce541f7f4f"
registries = "General"
uuid = "1183f4f0-6f2a-5f1a-908b-139f9cdfea6f"
version = "0.2.2+0"

[[deps.libdrm_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libpciaccess_jll"]
git-tree-sha1 = "28e57478e8a160d346a19c28b3fffb9273bcc9c2"
registries = "General"
uuid = "8e53e030-5e6c-5a89-a30b-be5b7263a166"
version = "2.4.134+0"

[[deps.libevdev_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "56d643b57b188d30cccc25e331d416d3d358e557"
registries = "General"
uuid = "2db6ffa8-e38f-5e21-84af-90c45d0032cc"
version = "1.13.4+0"

[[deps.libfdk_aac_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "646634dd19587a56ee2f1199563ec056c5f228df"
registries = "General"
uuid = "f638f0a6-7fb0-5443-88ba-1cc74229b280"
version = "2.0.4+0"

[[deps.libinput_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "eudev_jll", "libevdev_jll", "mtdev_jll"]
git-tree-sha1 = "91d05d7f4a9f67205bd6cf395e488009fe85b499"
registries = "General"
uuid = "36db933b-70db-51c0-b978-0f229ee0e533"
version = "1.28.1+0"

[[deps.libpng_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Zlib_jll"]
git-tree-sha1 = "e51150d5ab85cee6fc36726850f0e627ad2e4aba"
registries = "General"
uuid = "b53b4c65-9356-5827-b1ea-8c7a1a84506f"
version = "1.6.58+0"

[[deps.libva_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libX11_jll", "Xorg_libXext_jll", "Xorg_libXfixes_jll", "libdrm_jll"]
git-tree-sha1 = "7dbf96baae3310fe2fa0df0ccbb3c6288d5816c9"
registries = "General"
uuid = "9a156e7d-b971-5f62-b2c9-67348b8fb97c"
version = "2.23.0+0"

[[deps.libvorbis_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Ogg_jll"]
git-tree-sha1 = "11e1772e7f3cc987e9d3de991dd4f6b2602663a5"
registries = "General"
uuid = "f27f6e37-5d2b-51aa-960f-b287f2bc3b7a"
version = "1.3.8+0"

[[deps.mtdev_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "b4d631fd51f2e9cdd93724ae25b2efc198b059b1"
registries = "General"
uuid = "009596ad-96f7-51b1-9f1b-5ce2d5e8a71e"
version = "1.1.7+0"

[[deps.nghttp2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "8e850ede-7688-5339-a07c-302acd2aaf8d"
version = "1.67.1+0"

[[deps.p7zip_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "3f19e933-33d8-53b3-aaab-bd5110c3b7a0"
version = "17.8.2+0"

[[deps.x264_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "14cc7083fc6dff3cc44f2bc435ee96d06ed79aa7"
registries = "General"
uuid = "1270edf5-f2f9-52d2-97e9-ab00b5d0237a"
version = "10164.0.1+0"

[[deps.x265_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl"]
git-tree-sha1 = "e7b67590c14d487e734dcb925924c5dc43ec85f3"
registries = "General"
uuid = "dfaa095f-4041-5dcd-9319-2fabd8486b76"
version = "4.1.0+0"

[[deps.xkbcommon_jll]]
deps = ["Artifacts", "JLLWrappers", "Libdl", "Xorg_libxcb_jll", "Xorg_xkeyboard_config_jll"]
git-tree-sha1 = "a1fc6507a40bf504527d0d4067d718f8e179b2b8"
registries = "General"
uuid = "d8fb68d0-12a3-5cfd-a85a-d49703b185fd"
version = "1.13.0+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╟─2c8630b8-91e2-4563-814d-7d310cffb4ef
# ╟─5828a368-e629-4c38-8d07-68fa4fcd6a69
# ╟─ed32cd37-3b8b-439a-9c96-ca7da5e7a061
# ╟─4bbbade4-c2a0-4965-8ec8-ede9186de2fc
# ╟─8f217d9b-8848-4309-ac2c-b57fb782f2e6
# ╟─73edb666-0186-4298-a61d-c708c77e9010
# ╟─d41f2f9e-a0e7-4a1f-a958-cd8f5ba7ffe5
# ╟─cd6d3267-4cf1-436f-aeaf-f37f48ca1eab
# ╟─58642ad2-3aeb-4c55-ac3a-0cd1cd7bfaaf
# ╟─e51a2abf-e00d-4b80-aee4-9a740a8d8244
# ╟─ae2dd8d9-7774-42d9-8daa-de671c778558
# ╟─684c6152-63c6-47c4-a20d-d34bf2cc033b
# ╟─2324d582-e948-40d9-a5ca-e7af0c5d9321
# ╟─5fdb7601-2f73-4f08-8517-668df1886c33
# ╟─6161d57a-030f-4c47-8b35-41b1425146d4
# ╟─6359c098-d334-42ac-960f-190c73695606
# ╟─a468e6c6-8987-41dd-adfc-27f9c37e297c
# ╟─4d4e1abb-7063-4da4-b3a8-038499a94f97
# ╟─0ac3d670-a191-49e5-9242-e06e2230d8dc
# ╟─b7c67c72-bf87-4e5d-8169-1fe73e977f9d
# ╟─d015d7ea-8412-4bf3-8d4e-d8b895a5ee8f
# ╟─f990c30b-bab5-4937-8117-2abb82b3b2d0
# ╟─fcd5fea9-c3a3-4480-8242-75b3cce8d099
# ╟─3dc2f1ac-cdd0-460c-803f-47b6e91fc618
# ╟─ced15987-9ff1-4214-b30d-78e3805d9212
# ╟─8359da3d-375d-4a74-a49d-adc8e4611bab
# ╟─3be5a557-c355-466f-b439-e31d86823593
# ╟─d496fd8e-111c-4f94-bef4-37d08010e8b0
# ╟─2a460ffd-8507-4b9e-b367-6c6448329a9e
# ╟─663dee2f-75f6-4923-8c21-fc9daac8d095
# ╟─a8740a11-78f2-418f-94fe-b98fde0ef992
# ╟─d77d021c-7d48-43ce-8ea4-4e2571bd1491
# ╟─cdbe0d0c-ce72-405f-a80a-a52df24c6c03
# ╟─66a50cc3-7bea-45d0-908f-b12c529e82f2
# ╟─0c01a577-f171-4b3f-89ee-5d9e12dae9d4
# ╟─c9fa91ea-90ef-4064-ac2a-3509d11077ff
# ╟─5098a9ca-89f7-4f6d-8bfc-9eb18110e176
# ╟─4aaf3368-5614-4aef-ae4a-400efcf74895
# ╟─881564ee-5219-451f-8346-658f0aa4972f
# ╟─e9dd8aa4-5377-4877-9569-0720cda2504a
# ╟─c7773506-b308-431d-adb2-0c55c72e8879
# ╟─fb684796-9a16-41f2-bfe4-a4cb9160c265
# ╟─8e400126-63be-41db-b264-f3bbc7cda806
# ╟─07fe612f-3742-4d1b-bc90-c1fdf8bab30f
# ╟─b6805114-cac1-4866-ba9e-312946b7feb4
# ╟─a0e94996-dc43-4967-bda2-7cc9498a1eeb
# ╟─bb9916c2-47ee-403b-8382-ef41fbca57c3
# ╟─058f892b-1705-4821-bd6c-813fc6f30a78
# ╟─4193cb25-de59-49bb-a329-4c173ca18f8e
# ╟─1ba364ee-8920-4a9f-ad36-29d882f560eb
# ╟─488a36a0-fef6-475d-9f69-56801f0059f7
# ╟─fe4db7cb-f5fb-48d5-a26c-241a153ac55d
# ╟─e8dece0d-9a75-4e67-80ff-118603691c1e
# ╟─6c48f0d5-70cb-4cfa-80a2-2a3f2f5e84b1
# ╟─22598e72-fd83-4556-8a83-d1f32b919585
# ╟─3ea09b6d-e0a3-44fd-a0fa-99d4c6933321
# ╟─af146314-12f3-4e2c-a8cd-86e9f487e012
# ╟─c447185a-f13d-4d11-8233-1f572db1f917
# ╟─a8708162-de5d-4681-a23c-1c1019e9e3a5
# ╟─f917bfd2-d302-4845-88b3-fbf2127c054a
# ╟─ca9b9f44-bd2b-4baa-911c-ed2f09c009a0
# ╟─b1cb4e93-b317-4ce9-a3db-39acacd19fa1
# ╟─58b07e75-c184-48bc-bff8-64607e7f554a
# ╟─9c9af988-29f2-4bc6-b03f-56e694c27de3
# ╟─ba7bd9cf-44b4-40b5-a1d3-159f599e998f
# ╟─d41137aa-61f1-4efe-b3dd-6cba76026ecc
# ╟─43749024-ed93-41b0-9f62-e458e2abcfd5
# ╟─0d3b2041-9633-44bf-a09f-0d0626205826
# ╟─169ab7ab-14b1-4997-889c-6e7e1ff80147
# ╟─d3990929-d654-416b-b6e5-70eb74ffdb34
# ╟─e6d2158c-f3d4-444f-9d8b-19275bce6e18
# ╟─1b934ab4-2f1f-4fee-8aba-02185c2e12d2
# ╟─85f60edb-7ed6-4684-a332-488874658a59
# ╟─43a89c9e-85a1-49f9-852f-b02fed01dd0c
# ╟─3d129e5b-cb06-47b0-9490-f8391a9d120c
# ╟─df3ba2f9-aaf4-4579-89ad-69113ce5dc8e
# ╟─a9c02270-4c71-490a-928f-d465e8764576
# ╟─3ce227cc-37a2-4cd0-be06-d90e1cb23e0b
# ╟─8a565e25-34f2-459d-819f-c88cbc6d9c15
# ╟─1660096b-1f6f-426c-8a4b-5ab59e17bc10
# ╟─d365359b-6759-44c3-bf09-c35dadd62b29
# ╟─14584720-6811-4774-9fc0-54ce524c89c4
# ╟─258ecb33-9396-4d9c-afe4-871fd165b014
# ╟─866265b0-4c95-41ee-ad33-828868cf7fa9
# ╟─3355f4d0-fc6f-4b2c-88a3-79e2a3f93b60
# ╟─7d7befd2-5c57-401e-aa11-c922b301a6cf
# ╟─2c36c4b8-6fd9-4c7e-b448-b723c9845fbd
# ╟─e007c3d9-19d6-4184-8389-8da9e9c43f6f
# ╟─72d27ac6-ada4-42ed-8639-a5cfdba36283
# ╟─3f20fbab-1649-4e64-ad67-82e68e9995ca
# ╟─b1614bca-bc22-4b7c-bb55-10e1a1b30198
# ╟─7f3d23eb-66c6-4bdd-a777-87f165464b49
# ╟─fb5393a1-fca2-4512-bf78-1a36d61f99f5
# ╟─3ade6db8-8f2b-4de2-b981-038fe785d091
# ╟─425b6829-9b2f-4fdd-be67-aeed6daade64
# ╟─b37b67e2-b6c8-40d4-8a2c-0e67b4f9baa4
# ╟─168fcba2-8cdb-4265-97b2-8e5911b06867
# ╟─26ec7ca4-bfd5-447f-855a-57bba51da534
# ╟─260d3501-efa9-45fc-a083-5765a3b75d5b
# ╟─a5f5d98e-4e82-47e8-b795-66c28f1dda99
# ╟─451d41ed-27a9-403e-829a-4ba6507a8a9e
# ╟─cf19d614-6eef-423d-8844-6c845dcfa352
# ╟─2f25d04e-f1d4-413d-88fc-ccc005aabf06
# ╟─e4b18448-f22c-469a-9ebf-2b9ebeaae1e5
# ╟─270fa2d8-052c-4723-8abe-8c4a405c09fd
# ╟─d1b64d93-0b69-4e5f-b67c-5553149f5e9c
# ╟─fc8898a7-0a7a-4885-baec-3b8be4b7287a
# ╟─5a1b9117-e6d3-4173-8089-0c506beaba89
# ╟─c12054ea-bf1f-474a-b230-dc84e89bcda3
# ╟─8ef9629b-c5eb-4b03-a404-cec08ef209fd
# ╟─0d975012-eeeb-4e0c-ae69-caf8b75ffca0
# ╟─c170e12d-1c24-4de5-84ae-d17f34429b73
# ╟─7b8a8aaa-de42-49ca-ac85-932e15f7267a
# ╟─c9cbbbbe-4094-4f40-9870-8743051b7918
# ╟─fce4385a-84a0-4fc5-ac91-76b676a2428c
# ╟─e4808c39-e0ee-46f6-87ed-986bb6e107bd
# ╟─9630dc3a-f47c-4837-b5bf-83f877f0f86a
# ╟─14f8ffdb-f860-47d0-bbba-aa212338feea
# ╟─77c311bb-a653-4f3d-a2d3-a214346bf2fe
# ╟─d15b6e92-7a2d-486b-af8f-00628601216b
# ╟─fb28c09d-9b60-411d-9a49-d4046390a271
# ╟─9f00a6cd-a9c9-46b4-ba0d-1d701b218933
# ╟─6188fbea-678a-455e-85ec-dc61b5630f51
# ╟─d0ec579c-1e4e-47d8-bf1c-c9f1e4c45d1f
# ╟─564744c1-8b96-4f12-8e82-c6a503d3d1b3
# ╟─d45c0b0e-d001-4b96-9547-06536dc7c60b
# ╟─5ee3e7e0-54f3-44c7-939f-bbca1ebf191c
# ╟─69e5a800-11f7-4089-b5ef-02800ede04b9
# ╟─90ceed72-7135-4bcf-a84c-2d0becba87dc
# ╟─1e001bd3-4b56-4cc3-9520-8abd80f1678e
# ╟─3fbd3f6e-6a41-4218-9eef-2f83a15f2a58
# ╟─e8d9674b-2805-49f9-ad69-8c53e43a6788
# ╟─7973d2bd-9da2-4207-a312-05c96821ffaf
# ╟─01fe3772-a1f1-427f-889e-cdd3e6798b4c
# ╟─7c6f3ea5-daac-44db-8f50-8209fec6abf7
# ╟─e4972e77-9ab8-4e9f-9f74-2c97e93d5da0
# ╟─0fa7d657-25b4-486a-ab40-540b3fc2dca8
# ╟─53e373f3-1cfd-49c5-ad0c-409c1e9bb6f1
# ╟─580feaab-480a-40ee-871c-fa6fd8d66e7b
# ╟─18c70d80-e5a1-4723-a5c4-abedb813a1bd
# ╟─d297b3cc-bcf8-4ee3-8932-6a5a071a3830
# ╟─029b40b9-dbec-4123-88c1-2eb34e842a79
# ╟─d9c5c3b6-1879-4dd5-b4c0-6ba182883577
# ╟─65dcacbc-877a-44d2-9f58-cd5e8ad7bfdf
# ╟─fda4d4b4-c824-4f27-81e8-80f323643be9
# ╟─3df35126-dd23-47de-9f81-e3122556e9af
# ╟─4e5e555e-f605-4f00-9d8d-c408ba30788d
# ╟─49278511-23c7-4e87-bf50-5c2d11a2f72e
# ╟─58876ae8-b3c9-4579-b3bd-00ea283c3c25
# ╟─f7707c3f-e8c9-4a4a-ae87-990575e24f76
# ╟─7276a59b-8d1e-4cd5-9aaa-827688769bdd
# ╟─6af3525f-4738-453d-99ab-e492fc015315
# ╟─cc784ba6-ab5a-4e5d-941b-6eab7a802573
# ╟─eb99b716-1cee-456f-ba52-90e259325870
# ╟─744f81be-d3d2-4de4-904d-b68f3c66348f
# ╟─d0aa166a-3483-4a00-baa0-d1851ad5b9e0
# ╟─e8d4090a-d1a4-44e8-ba05-a71bac47b128
# ╟─09ed7123-dceb-451c-8007-f3fef2ae71b9
# ╟─b76a8e9f-6c36-428b-9026-4c3418c22661
# ╟─d744b733-4a46-4205-ba52-729a77287f5a
# ╟─23d66072-6000-4e23-85e1-546310bdff73
# ╟─89bbcfcb-cd64-430c-a27c-d9196bd6a89f
# ╟─bbdb5d36-f03f-4209-883a-caaac0c23b36
# ╟─b3acc976-fe5c-4e09-a576-b27e4e8f0f3d
# ╟─485ec6b2-427f-4360-bafc-3c986ce7d125
# ╟─38e6bca3-4f50-4c98-be16-509268a030f2
# ╟─c86c9136-742d-4d5e-b83f-51393f546c45
# ╟─14eeae09-0570-4fb5-a320-cbf8dca52f4b
# ╟─771d170b-a71c-44ae-980b-101f9dca5bc4
# ╟─1b43458f-e1a0-4f6b-aee5-bb845e678831
# ╟─2ddd9860-3743-4289-abbc-4441f2e65d76
# ╟─42a5e605-cfe0-4fea-88a3-947b415b916b
# ╟─a275790e-6310-4151-a6db-f67c79b94766
# ╟─aed0bfbc-f8e9-466c-a0cb-2ed38f0e6af5
# ╟─73f98aff-0780-446a-a1bf-9c275a6dd0e6
# ╟─e55c00d3-cf2c-49ff-a9af-1d22d5b16c09
# ╟─c36c0a70-4159-4b96-8d81-463fd0a214cc
# ╟─ed0de60c-de58-4f40-89dd-77e100854325
# ╟─a7340aeb-76bc-4819-9cbb-24547d29a3bf
# ╟─5d0d7d02-4695-4cb6-93f6-8aa57e2e2b88
# ╟─bfda3c96-d675-41d0-af67-f49b8644c55f
# ╟─294e716b-31a0-4c27-8d9f-b1fe16c8debd
# ╟─c0ed4c99-8a43-4d66-a0ba-e6748f019270
# ╟─8ecbc49d-d122-494d-b439-7db62a93ca2c
# ╟─8189ee1f-9733-4e5c-a02e-dbe8688046ec
# ╟─b61de627-cf45-4599-89cc-20dfa9371145
# ╟─8975789d-04d9-48aa-9030-361d07cc2df1
# ╟─aed70038-9b95-43aa-8a82-2821bbadddb7
# ╟─8f5fa930-87ea-4dc2-b916-fb82bd36f7b9
# ╟─a923dd7a-a977-46f1-aa57-330d6625b96a
# ╟─c493bb59-b277-4f45-8b1a-8905d3cef7dd
# ╟─bc17b1d4-3fef-4e50-9527-74497fd925a7
# ╟─a477ab78-ce11-4ce5-85b5-df7b18c48e92
# ╟─277aa9c5-b50d-45e8-9a1f-309d0190b9cc
# ╟─1d75ef50-fe83-4850-ac2b-744c50a895db
# ╟─cacc04e1-05ea-4537-bdba-76375f000277
# ╟─9f3eeac5-f02d-463f-9fbc-00302801f46c
# ╟─14d0ea61-fe70-4063-930e-99ff46f843aa
# ╟─fae453e2-3f9d-4fdc-9cea-d490276b9f5c
# ╟─b2b7c86b-7f28-430a-9bf6-25547be992a7
# ╟─82c1132a-3845-4b1c-9bff-eaed8d7082d8
# ╟─6ae58e9e-55fe-4f9c-9596-a1a857808123
# ╟─80a1c3e7-a9cd-4723-b354-5c0fea438f13
# ╟─23e3d550-089a-4a1a-a866-2648bffc704d
# ╟─de949862-efbc-44a6-b95b-103c630e967a
# ╟─0b19c3a1-4ba0-40ea-bacd-e32f92cfe596
# ╟─cb30455b-5fb5-4125-af4a-d5a3be97fcf5
# ╟─378527c4-a316-423b-8ef7-6f5a5e8b81e6
# ╟─d37179c2-e371-460d-88cd-1a28a3b33054
# ╟─7e58216c-09c6-4e95-b019-87cca8dd8f72
# ╟─5d418e52-b08e-404f-bd1a-e8d3c12ffc23
# ╟─564ac000-a2b6-44f8-a8be-1d73917bbaf3
# ╟─297f2c6e-2112-45b4-98ed-39671587950d
# ╟─ffe4953b-dec7-4248-8703-76504e7553f1
# ╟─9642d81b-cee3-425c-9b9c-d7089b2adeb3
# ╟─a8caebc7-13e9-470c-90a7-c6f0797bbd78
# ╟─0f8411f9-ba0f-4d53-aed8-d0a60a8adda0
# ╟─27ff3bd7-b3b5-40dc-891d-04200e12d89e
# ╟─f123390d-961b-4625-84f3-fb5f3a7bc0a9
# ╟─7bb1e678-2b40-46f5-a94b-4021195285e1
# ╟─d4ed5f43-3a6d-40ca-bfc8-869938789d7e
# ╟─03d72091-391f-4858-b7f8-969e47288be9
# ╟─8a2c8df3-765b-43bd-96ae-916485758339
# ╟─7fc592b2-1df6-4b31-9bc5-0724d1d384d8
# ╟─4056b29c-37ca-4c06-a75e-2beb8cda7beb
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
