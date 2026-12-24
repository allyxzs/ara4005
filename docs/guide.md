# ARA 4005 · Planner · Wedding — Usage Guide

![Banner](banner.svg)

## English

ARA 4005 is the **Planner** for **Wedding** celebrations: a local-first agent that keeps tasks, deadlines, budget, and countdown in one calm place, so the couple can enjoy the engagement instead of juggling spreadsheets. It plans forward — from the first venue visit to the first dance — while keeping every detail on your own device.

### What it does

- **Task timeline** — wedding tasks with deadlines, owners, and status, ordered by when they actually need attention.
- **Budget tracking** — categories for venue, food, attire, music, and photography, with planned versus spent at a glance.
- **Countdown** — days remaining until the wedding, with milestones that make progress visible.
- **First dance** — shortlist songs, note the moment you want, and keep rehearsal reminders gentle.
- **Bouquet toss** — plan the toss (or its modern alternatives) and who is included, kindly.
- **Vows** — draft and revise vows privately, with prompts in EN, PT, and ES.
- **Guest book** — collect guest names and messages plan, plus thank-you tracking after the day.

### Using the web page

Open `index.html` (or the GitHub Pages site). Add tasks and budget lines, watch the countdown, and switch between English, Portuguese, and Spanish at any time. Everything runs in the browser and stays on the device (local-first): no account, no tracking, no network calls required. Export or copy your plan when you want to share it with a partner or planner.

### Using the Crystal core

Crystal is the primary language of this repository. The planning logic lives in `src/ara4005.cr`, with a runnable demonstration in `src/demo.cr`:

```sh
crystal run src/demo.cr   # print a sample wedding plan
crystal spec              # run the Crystal specs in spec/
node tests/run.mjs        # run the web checks (Node 20+)
```

The core models tasks, deadlines, budget categories, and countdown milestones as plain data and renders summaries in EN/PT/ES, keeping every rule testable without a browser. The web page mirrors the same concepts so both surfaces stay in parity.

### Privacy and data

Guest lists, budgets, and vow drafts are personal. Keep plans on your own device, share only what vendors and family need, and delete local copies when they are no longer needed.

---

## Português (pt-BR)

O ARA 4005 é o **Planejador** de celebrações de **Casamento**: um agente local-first que mantém tarefas, prazos, orçamento e contagem regressiva em um só lugar tranquilo, para o casal aproveitar o noivado em vez de brigar com planilhas. Ele planeja para frente — da primeira visita ao local à primeira dança — mantendo tudo no seu aparelho.

### O que ele faz

- **Linha do tempo de tarefas** — tarefas com prazos, responsáveis e status, na ordem em que precisam de atenção.
- **Orçamento** — categorias de local, comida, trajes, música e fotografia, com planejado versus gasto.
- **Contagem regressiva** — dias até o casamento, com marcos que mostram o progresso.
- **Primeira dança** — lista de músicas, o momento desejado e lembretes gentis de ensaio.
- **Buquê** — planeje o arremesso (ou alternativas modernas) e quem participa, com carinho.
- **Votos** — rascunhe e revise votos em privado, com sugestões em EN, PT e ES.
- **Livro de convidados** — nomes e mensagens, além do acompanhamento de agradecimentos depois.

### Usando a página web

Abra `index.html` (ou o site no GitHub Pages). Adicione tarefas e itens de orçamento, acompanhe a contagem e alterne entre inglês, português e espanhol. Tudo roda no navegador e fica no aparelho (local-first): sem conta, sem rastreamento, sem rede.

### Usando o núcleo Crystal

Crystal é a linguagem principal. A lógica fica em `src/ara4005.cr`, com demonstração em `src/demo.cr`:

```sh
crystal run src/demo.cr   # imprime um plano de casamento de exemplo
crystal spec              # executa os specs Crystal em spec/
node tests/run.mjs        # executa as verificações web (Node 20+)
```

### Privacidade e dados

Listas de convidados, orçamentos e votos são pessoais. Mantenha os planos no seu aparelho, compartilhe só o necessário e apague cópias locais quando não forem mais precisas.

---

## Español

ARA 4005 es el **Planificador** de celebraciones de **Boda**: un agente local-first que mantiene tareas, plazos, presupuesto y cuenta atrás en un solo lugar tranquilo, para disfrutar el compromiso en vez de pelear con hojas de cálculo. Planifica hacia adelante — de la primera visita al lugar al primer baile — guardando todo en tu dispositivo.

### Qué hace

- **Línea de tiempo de tareas** — tareas con plazos, responsables y estado, en el orden en que necesitan atención.
- **Presupuesto** — categorías de lugar, comida, atuendo, música y fotografía, con lo planeado frente a lo gastado.
- **Cuenta atrás** — días hasta la boda, con hitos que muestran el progreso.
- **Primer baile** — lista de canciones, el momento deseado y recordatorios amables de ensayo.
- **Ramo** — planifica el lanzamiento (o sus alternativas modernas) y quién participa, con cariño.
- **Votos** — redacta y revisa votos en privado, con ideas en EN, PT y ES.
- **Libro de invitados** — nombres y mensajes, además del seguimiento de agradecimientos.

### Usar la página web

Abre `index.html` (o el sitio de GitHub Pages). Añade tareas y partidas, sigue la cuenta atrás y cambia entre inglés, portugués y español. Todo funciona en el navegador y queda en el dispositivo (local-first): sin cuenta, sin rastreo, sin red.

### Usar el núcleo Crystal

Crystal es el lenguaje principal. La lógica vive en `src/ara4005.cr`, con demostración en `src/demo.cr`:

```sh
crystal run src/demo.cr   # imprime un plan de boda de ejemplo
crystal spec              # ejecuta los specs de Crystal en spec/
node tests/run.mjs        # ejecuta las comprobaciones web (Node 20+)
```

### Privacidad y datos

Las listas de invitados, presupuestos y votos son personales. Guarda los planes en tu dispositivo, comparte solo lo necesario y borra las copias locales cuando ya no las necesites.
