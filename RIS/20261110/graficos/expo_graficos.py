# 14 (extracción 10/11): años de matrícula entre los 0 y 4 años según la edad del niño cuando abrió el jardín
import os, matplotlib.pyplot as plt
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))  # corre desde RIS/20261110
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,'axes.grid':True,'grid.color':'#e6e5e1','grid.linewidth':0.6})
AZUL, GRIS = '#2a78d6', '#52514e'

# coeficientes copiados del list del log_expo_pe_20261019.txt
grupos = ['Nació el año de la apertura\no después (n = 15.639)', 'Tenía 1–2 años\n(n = 10.539)', 'Tenía 3–4 años\n(n = 12.950)']
b = [0.1266822, 0.1212549, 0.0398663]
se = [0.0240643, 0.0209604, 0.0167665]

fig, ax = plt.subplots(figsize=(8, 4.6))
ax.errorbar(range(3), b, yerr=[1.96*s for s in se], fmt='o', color=AZUL, ms=7, elinewidth=1.8, capsize=0)
for i in range(3):
    ax.annotate(f'+{b[i]:.2f}'.replace('.', ','), (i, b[i]), xytext=(10, 0), textcoords='offset points', va='center', color=AZUL)
ax.axhline(0, color=GRIS, lw=0.8)
ax.set_xticks(range(3)); ax.set_xticklabels(grupos); ax.set_xlim(-0.5, 2.5)
ax.set_ylabel('Años adicionales matriculado entre los 0 y 4 años')
fig.suptitle('Primera etapa según la edad del niño cuando abrió el jardín (IC 95%). Media control: 1,39 años', x=0.01, ha='left')
fig.tight_layout(); fig.savefig('graficos/expo_01_anios_mat.png', dpi=200)
