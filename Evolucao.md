## [2026-12-09] Folha por funcionário no cadastro

- Os planos deixam de dizer empregados incluídos. A folha fica add-on por funcionário.

## [2026-12-09] Formulário do Emissor como ME

- O Emissor oferece folha, IR e A1 no formulário, como o ME.

## [2026-12-09] Emissor com a lista do Avançado

- A home diz contabilidade mais 150 emissões no plano. A lista do Emissor copia o Avançado, com 150 emissões por mês.

## [2026-12-09] Cadastro sem a frase da 6ª nota

- Português, inglês e espanhol ficam na 151ª nota.

## [2026-12-09] Home sem a frase da 6ª nota

- O cartão fica na 151ª nota do mês a R$ 4,99.

## [2026-12-09] Cartão Emissor depois do Avançado

- O cartão de planos fica depois do Avançado de R$ 380.

## [2026-12-09] Faixa Emissor na AWS

- O formulário aceita a faixa emissor_nf.

## [2026-12-09] Faixa Emissor no Firestore

- O formulário aceita a faixa emissor_nf.

## [2026-12-09] Textos do Emissor de NF

- Nome, itens do cartão e pergunta frequente em português, inglês e espanhol.

## [2026-12-09] Emissor de NF no cadastro

- Primeira faixa do formulário em /contabilidade, com boleto de honorário de R$ 480.
- O preço de tabela mostrado é R$ 673 e o total com o app é R$ 499,99.

## [2026-12-09] CNPJ Técnico no Enquadramento

- Primeira opção do cadastro em /contabilidade, sem PIX e sem boleto de honorário.
- O pedido segue para o novo cadastro do CRC.

## [2026-12-09] Card CNPJ Técnico no site

- Primeiro card em Nossos planos de atendimento e painel na parte financeira.
- /contabilidade: card em primeiro, pedido sem mensalidade de honorário.
- Composição: Play R$ 19,99/mês, total R$ 19,99, ou R$ 239,88 à vista.

# Evolucao — Web_perfectgest

## [2026-12-09] Composição dos planos na home

- Em Nossos planos de atendimento, cada plano mostra o honorário promocional, a assinatura do app na Play (R$ 19,99) e o total mensal.
- Fidelizado passa de R$ 59,99 por R$ 38,33, desconto de 36,1%.

## [2026-12-08] Formulário da home e WhatsApp da contabilidade

- O campo escondido do formulário deixou de usar autocomplete de senha. Fica somente leitura até a pessoa digitar, para o navegador não descartar o contato na API.

- Se o envio da home grava, a página mostra Enviado para o escritório. Se não grava, abre o WhatsApp na mesma aba com o contato, sem texto de erro.

- A home deixa de dizer que o WhatsApp abriu quando o envio falha. O contato gravado avisa o escritório; se o servidor não gravar, a mensagem diz isso e oferece o link real para o 54 99973-0205.
- O campo escondido do formulário deixou de se chamar website, para o navegador não disparar o honeypot.
- /contabilidade usa o mesmo WhatsApp. Se o cadastro na nuvem falhar, o botão Falar no WhatsApp leva o resumo do pedido.
- A folha na home e na /contabilidade deixou o add-on de R$ 99,99. Passa a R$ 60,00 no primeiro dia 10, R$ 39,99 nos seguintes e R$ 60,00 na rescisão, por funcionário, fora do boleto do plano.

## [2026-12-08] Primeiro celular da página de ferramentas

- O celular da esquerda em `/ferramentas` deixou de mostrar o CRC Admin e passou a mostrar a tela de Orçamentos e Gestão.

## [2026-12-08] Página de outros aplicativos

- As seções de ferramentas da empresa e da rotina pessoal saíram da home e foram para `/ferramentas`.
- O menu da home ganhou o link Outros Aplicativos. O topo dessa página repete o menu e o leque de três celulares, com CRC Admin, a agenda da barbearia e a Rodada de Negócio B2B.

## [2026-12-03] Home antiga em Flutter fora do ar

- `/?flutter=1` deixa de abrir a home antiga. O endereço `/` continua na página estática.
- Saiu de `main.dart` o código dessa home e das telas que só ela abria. Orçamento, Barber, `/contabilidade`, o certificado A1 e as políticas permanecem.

## [2026-12-03] Tabela do MEI fidelizado

- O preço de tabela do MEI fidelizado passou a R$ 54,99, riscado. Sobre o valor cobrado de R$ 38,33, o desconto exibido ficou em 30,3%. O valor cobrado não mudou.

## [2026-12-03] Preço riscado e selo na home

- Os cartões de planos da home passaram a mostrar o preço de tabela riscado, a linha de/por e a etiqueta de desconto. O MEI fidelizado ficou com 35,8% OFF anual, sem preço anual riscado. O A1 ficou com 44% OFF. Os valores cobrados não mudaram.

## [2026-12-03] Banner da virada de 2027

- A home e /contabilidade ganharam uma faixa abaixo do menu: os preços com desconto valem até 31 de dezembro de 2026 e voltam ao preço de tabela em 1º de janeiro de 2027. Os valores cobrados não mudaram.

## [2026-12-03] Brasão maior e frases verdes

- O brasão grande da home e de /contabilidade passou a usar a largura da seção no celular e 420 px no computador. O brasão do menu continua em 36 px.
- No modo claro, as frases e os botões de contorno de /contabilidade ficaram verde-escuros. Os botões de ação continuam verdes.
- As frases do serviço e do consentimento em /contabilidade escrevem Perfect na cor do texto e Gest em verde.

## [2026-12-03] Brasão, marca e letras

- O brasão da seção do escritório em /contabilidade passou a ter 320 px de largura, ou a largura da tela quando ela é menor. O brasão do topo continua em 36 px.
- O nome PerfectGest na home e na marca de /contabilidade ficou com Perfect na cor do texto e Gest em verde. No modo claro, o Gest usa verde escuro. PerfectGest Dev, ContábilGest, o título da aba e o WhatsApp não mudaram.
- As letras da home subiram 15%. No restante do site, a escala de texto do aplicativo também subiu 15%. Os preços e o cadastro não mudaram.

## [2026-12-03] Correção do verde no link de consentimento

- O link da política de privacidade no cadastro usava uma cor variável dentro de um estilo constante. A compilação web parava nesse ponto.

## [2026-12-03] Verde escuro no claro e volta à home

- No modo claro, os textos verde-claros da home e de /contabilidade passaram para verde escuro. Os botões continuam verdes.
- No topo de /contabilidade, o aviso de modo virou o link "Voltar para a página principal".

## [2026-12-03] Explicação da medição por NF

- A explicação de que as notas fiscais medem o volume do escritório entrou abaixo da frase dos honorários em /contabilidade e abaixo dos cartões de planos na home.

## [2026-12-02] Moldura em todas as telas de /contabilidade

- Cada tela do funil foi encaixada na moldura aprovada. O selo do certificado A1 permanece como está. O cadastro não mudou.

## [2026-12-02] Amostra da moldura na primeira tela

- A primeira tela de /contabilidade foi encaixada na moldura só como amostra, em docs/amostra-moldura-primeira.png. A página não foi alterada.

## [2026-12-02] WhatsApp do formulario/home → 54 99973-0205

- Links `wa.me` da home passam de 5551989045442 para 5554999730205 (+55 54 99973-0205).

## [2026-12-02] Formulario contato: API resiliente + WhatsApp sempre

- POST `/api/leads` nao aborta se o Postgres falhar: tenta e-mail ao escritorio e devolve 201 com `persistError` quando o mail for.
- `/health` faz `SELECT 1` (deixa de mentir `storage:postgres` so porque ha pool).
- Home `#contato`: apos validacao local, sempre abre WhatsApp mesmo se a API falhar.
- Operador: Manual Deploy `perfectgest-leads-api-6v1e` + publish-web; se persist continuar a falhar, corrigir `DATABASE_URL` (ver `docs/RENDER_LEADS_POSTGRES.md`).

## [2026-12-02] Degradê sob as telas da home

- Um brilho verde em degradê ficou atrás da base das três telas. No escuro ele é mais visível. No claro, o mesmo degradê fica mais suave.

## [2026-12-02] Bases das telas mais próximas

- A folga transparente em volta de cada aparelho foi cortada. As bases ficam mais juntas e a tela do centro fica por cima das laterais.

## [2026-12-02] Telas do herói com fundo transparente

- As três telas do herói foram trocadas de novo. Agora são PNG com fundo transparente, na mesma ordem e no mesmo leque.

## [2026-12-02] Telas novas no herói da home

- As três telas do herói foram trocadas pelas imagens novas, na ordem Lançar, Início e Obrigações.
- Elas ficam em leque, com uma sobreposição leve só na base, e sem o retângulo de fundo atrás da imagem.

## [2026-12-02] Layout da home no claro e no escuro

- /contabilidade deixou o cartão antigo da parceria. Claro e escuro usam o herói da home: título legível, botão verde e a tela do celular ao lado no desktop.
- O cadastro segue o caminho de antes. PerfectGest no Firebase e Escritorio001 no CRCadm.

## [2026-12-02] Telas do funil no tamanho do celular

- As capturas de /contabilidade deixaram de ser faixas largas. Cada imagem fica centralizada, com no máximo 320 px, na proporção da tela do celular.

## [2026-12-02] /contabilidade deixa o escuro antigo

- No escuro, a página de honorários abria o tema dourado antigo, com título ilegível e o brasão de fundo branco. Agora segue a home: texto claro, botão verde e o brasão do modo do aparelho.

## [2026-12-02] Publicação sem a pasta docs do Carnívoro

- O envio parava porque `CARNIVORO-IA-APP\docs` não está nesta máquina. As páginas legais do Carnívoro já geradas são mantidas e a publicação segue.

## [2026-12-02] Correção da publicação de /contabilidade

- O cartão de plano lia o tema sem receber o contexto do Flutter. A compilação web parava nesse ponto. O método agora recebe o contexto do `build`.

## [2026-12-02] Visual da home em /contabilidade

- A página de honorários passou a usar o verde da home e segue o modo claro ou escuro do aparelho. O chip no topo mostra qual modo foi identificado.
- O cadastro continua no caminho de antes: PerfectGest no Firebase e Escritorio001 no CRCadm. Os campos e os preços não mudaram.

## [2026-12-02] Amostra visual de /contabilidade

- A página temporária de honorários usa o visual da home e os textos do funil que está no ar. O cadastro da amostra não é enviado.

## [2026-12-02] Home aprovada no código

- A home estática passou a usar o visual aprovado, com modo claro automático e o brasão de fundo branco nesse modo.
- O brasão pequeno do topo troca junto com o modo, no mesmo tamanho de antes.
- O formulário de contato grava o lead e avisa o escritório pela API já existente. O funil de honorários não mudou.

## [2026-12-02] Letras da amostra em 18%

- A redução das letras da página temporária passou de 33% para 18% em relação ao tamanho original.

## [2026-12-02] Letras menores na amostra

- As letras da página temporária foram reduzidas em 33%.

## [2026-12-02] Brasão maior no lema

- O brasão da seção de Ética, Precisão e Excelência ficou maior.

## [2026-12-02] Cartão 3D do lema

- A seção de Ética, Precisão e Excelência virou um cartão preto com relevo, no tom do fundo do brasão.

## [2026-12-02] Posição do brasão no lema

- A frase “O lema do atendimento” ficou alinhada à esquerda, e o brasão passou para baixo dela.

## [2026-12-02] Brasão no lema da amostra

- O brasão ficou em tamanho médio à esquerda do texto de Ética, Precisão e Excelência.

## [2026-12-02] Rodapé da amostra

- Saiu o link “Abrir site em flutter” da amostra temporária.

## [2026-12-02] Cartão de aplicativo personalizado

- As ferramentas da empresa e as pessoais ganharam um cartão de aplicativo sob medida, com o brasão da PerfectGest Dev e o contato.

## [2026-12-02] Texto do MEI Fidelizado

- O cartão MEI Fidelizado passou a incluir a autocontabilidade no aplicativo, com livro caixa e contas a pagar e a receber.

## [2026-12-02] Cartão de extras da amostra

- O cartão Extras explica que os serviços entram conforme a necessidade da empresa. A nota extra passou a ser a emissão de NFS-e fora do plano, a R$ 4,99 cada.

## [2026-12-02] Título e cartões MEI da amostra

- O título dos preços passou a ser “Nossos planos de atendimento”. O MEI Básico ganhou renovação todo mês. O Fidelizado mostra 12 × R$ 38,33, com renovação a cada 12 meses.

## [2026-12-02] Ordem do lema e dos honorários

- Na amostra temporária, o lema de atendimento passou a vir antes dos honorários do escritório.

## [2026-12-02] Textos da amostra visual

- A amostra temporária tirou a frase do comércio, passou o app para Orçamentos e Gestão de Serviço, reescreveu os três passos do escritório e ligou os honorários à página de contratação. O site no ar não mudou.

## [2026-12-02] Amostra visual da PS com textos do PDF

- A página temporária `docs/amostra-visual-ps.html` usa o visual escuro e o verde da amostra da PS Junior, com os textos e os dados do PDF da home. O site no ar não mudou.

## [2026-12-01] Pausa para retomar

- As amostras ficam em `docs/`. A home a revisar é `docs/amostra-home-escritorio-nova.pdf`. Os honorários, com o texto da página no ar e só a cor nova, estão em `docs/amostra-contabilidade-cores.pdf`. O site no ar não foi publicado com essa alteração.

## [2026-12-01] Amostra de honorários só com cor nova

- A amostra de honorários voltou ao texto da página que está no ar. Mudou apenas a cor, no padrão da amostra da home.

## [2026-12-01] Amostra de honorários completa

- O PDF de honorários passou a repetir a página no ar: imagens do aplicativo, detalhe de cada plano e o formulário de compra. O visual segue a amostra da home. O envio e o CRCadm não mudaram.

## [2026-12-01] Amostras da home e dos honorários

- O primeiro bloco da home ficou branco, com letras pretas e botões em relevo. Os outros blocos ficaram num cinza mais claro. A página de honorários ganhou um PDF próprio, sem mudar o envio nem o CRCadm.

## [2026-12-01] Amostra: preços sem limite de notas e blocos em relevo

- Os cards de preço deixam o limite de notas para a página de honorários e explicam que o plano varia pelo volume de operações. Os blocos ganham afastamento e relevo.

## [2026-12-01] Amostra visual da home

- O PDF de revisão ganhou cinza Nardo, botões verde-oliva, preços de `/contabilidade`, dados do CRCRS e o popup de proposta ou visita. A home no ar não mudou.

## [2026-12-01] Amostra: app pessoal e links da Play

- A amostra inclui a seção de ferramentas pessoais com o Scanner de Rótulo Carnívoro IA e o link da Play em cada aplicativo.

## [2026-12-01] Amostra da home do escritório

- PDF de revisão em `docs/amostra-home-escritorio.pdf`. A home no ar não foi alterada.

## [2026-11-28] Políticas do Scanner de Rótulo Carnívoro IA

- Quatro páginas estáticas em PT-BR: privacidade, termos, exclusão de dados e FAQ, a partir dos markdowns do app.
- O comando `scripts/publicar_politicas_carnivoro_ia.ps1` relê esses textos e publica no site.

## [2026-11-24] Ícone público do Agenda Barbeiro

- O escudo prateado com o poste é o ícone do atalho, do cartão sem logo e do topo da página quando a loja não tem logo. O logo de cada barbearia não muda.

## [2026-11-24] Escolher qual horário desmarcar

- Se o telefone tem mais de um horário futuro, a página lista todos. Menos de 3 horas fica cinza e sem toque. Um só, com 3 horas ou mais, segue preenchendo o formulário.

## [2026-11-24] Agendamento acima do reagendamento

- Na página de agendar, o título Agendamento fica em cima e Reagendamento desce para baixo dos botões, os dois em 20 px. Com comprovante já anexado, Fazer o pagamento fica inativo e Agendar continua liberado.

## [2026-11-24] Brasão corrigido em /contabilidade

- O logo do topo e o brasão do hero da página `/contabilidade` usam a faixa “ÉTICA - PRECISÃO - EXCELÊNCIA”.

## [2026-11-24] Brasão corrigido na home

- O logo pequeno e o grande da página HTML passam a usar a faixa “ÉTICA - PRECISÃO - EXCELÊNCIA”.

## [2026-11-24] Rodapé da home

- O rodapé tem o link `/?flutter=1` para abrir o site em Flutter e a linha de direitos reservados de 2026.

## [2026-11-24] Selo do hero

- O selo CRC Ativo passa a ser Sistema Inteligente Ativo.

## [2026-11-24] Botão do ContabilGest no hero

- O segundo botão do hero abre o ContabilGest na Google Play.

## [2026-11-24] Portfólio na Play

- O rodapé aponta para a página de desenvolvedor na Google Play.

## [2026-11-24] Endereço e horário na home

- A visita presencial mostra Rua Pietro Fiorelli, 61, Rio Branco, Caxias do Sul - RS.
- O horário é agendado com o contador Marcos pelo telefone 54 99973-0205.

## [2026-11-24] Ícones do Agenda Barbeiro e da Rodada

- O card Agenda Barbeiro mostra o escudo com o poste de barbeiro.
- O card B2B Rodada Negócio mostra o escudo verde com o P.

## [2026-11-24] Novo ícone do Orçamentos e Gestão

- O card em destaque usa o escudo verde e azul no lugar do ícone anterior.

## [2026-11-24] Ícone do Orçamentos e Gestão

- O ícone do app fica à esquerda do nome Orçamentos e Gestão no card em destaque.

## [2026-11-24] Ícone do ContábilGest na home

- O ícone do app fica à esquerda do título da seção ContábilGest.

## [2026-11-24] Play da Rodada Negócio

- O card B2B Rodada Negócio abre `com.perfectgestdev.rodada_negocio` na Google Play. O marcador do link saiu.

## [2026-11-24] Título da home e bloco do brasão

- O título da home passa a ser “Contabilidade Presencial na Serra Gaúcha - RS, para prestadores de serviço.”
- O brasão e o nome ficam num bloco branco, e “Soluções para Profissionais” fica mais afastado.

## [2026-11-24] Home no aspecto de /contabilidade

- A landing usa o fundo cinza, o cartão branco e os botões dourados da página `/contabilidade`.
- O brasão do escritório passa a ser a versão com fundo branco. Políticas não foram alteradas.

## [2026-11-24] Marca do escritório na home e em /contabilidade

- O brasão do escritório e o nome PerfectGest, com Gest em verde `#4AA969`, entram na landing e no topo de `/contabilidade`.
- Políticas, Barber e o wordmark do restante do site ficam como estavam.

## [2026-11-24] Página /contabilidade alinhada à home

- Textos, selo, duas colunas e a confirmação da rota `/contabilidade` passam a falar de parceria em Caxias do Sul, ContábilGest e isenção do Orçamentos e Gestão.
- O envio para o gerenciador do escritório ficou igual: mesmos campos, mesmo `_openProposal` e mesmos serviços AWS/Firestore. A página do Escritorio001 não usa esse visual.

## [2026-11-24] Landing da home para prestadores de serviço

- A `/` deixa de mostrar a splash do Flutter e passa a ser a landing de Orçamentos e Gestão, com atendimento presencial em Caxias do Sul.
- Nas outras rotas o Flutter continua a abrir. Endereço, horário, Play da Rodada e portfólio ficam com marcador.

## [2026-11-23] Cartão do WhatsApp por loja

- Cada link `/Barber_Hairdresser/{loja}` leva o nome e o logo dessa loja (`/barber-logo/{loja}.png`). Sem logo, o cartão usa o ícone do Agenda Barbeiro (`/barber-app-logo.png`). O PNG único da loja piloto deixa de ser o cartão de todas.

## [2026-11-23] Versão da Play na página

- A faixa do agendar e o rodapé mostram V 1.0.32, o mesmo nome que sobe para a Play.

## [2026-11-23] Grade, terceiro horário e comprovante PIX

- Consulta do dia que falha mostra o erro e não abre a grade livre.
- O mesmo minuto aceita outro documento `slot_…_r`, `slot_…_r2` até `_r8` quando o anterior já está cancelado ou concluído.
- Comprovante PIX acima de cerca de 700 mil caracteres não entra na ficha; o horário grava e a tela avisa.

## [2026-11-23] Agendar com horário cancelado e telefone sem +55

- Causa do «A loja não pode receber este agendamento agora»: o minuto já tem documento cancelado ou concluído e o PATCH anónimo volta 403 (regras na nuvem de 11/11). A loja `barbearia_do_marcos` está active e com billing active.
- Se a regravação do mesmo documento for negada, o site cria `slot_…_r` no mesmo minuto. Horário marcado continua recusado.
- Telefone visível: DDD + número (`49 99730205`, `54 999730207`). Colar +55 tira o DDI.
- O erro na tela deixa de mostrar o prefixo `Bad state:`.

## [2026-11-22] Agendar em horário liberado

- Se o documento do minuto já existe e não está marcado, o 403 também segue para a regravação. A mensagem deixa de mostrar o JSON da nuvem.

## [2026-11-22] Cartão Fidelidade em R$ 38,33

- O cartão mostra R$ 38,33/mês, a renovação em 12 meses, o de/por R$ 59,70 e o selo 35,8% OFF. Saiu o texto Boleto CNPJ. O formulário avisa o programa de indicações.

## [2026-11-21] Cartão Básico Fidelizado

- Parcela de R$ 38,33/mês em negrito. À vista continua R$ 456,99. Selo 35,8% OFF e desconto de R$ 254,83 (de R$ 711,82).

## [2026-11-21] Sincronizar e reagendar

- O botão Sincronizar a Agenda lê o dia na hora e mostra «Agenda sincronizada».
- O horário antigo só é cancelado depois que o novo agendamento existe.

## [2026-11-21] Horário cancelado

- Se o documento do minuto existe e não está `scheduled`, o site regrava o novo cliente. Marcado continua recusado.

## [2026-11-21] Serviços ao vivo

- A cada 20 s a página relê preço, tempo e horários do profissional aberto.

## [2026-11-20] Grade e auxiliar

- Admin: botão Remover põe o profissional `active: false` e ajusta `staffSeatCount`.
- Página de agendamento recarrega os horários do dia a cada 20 s.

## [2026-11-20] Reagendar Barber — CSP

- `web/index.html` `connect-src` inclui `https://us-central1-perfectgest-barber.cloudfunctions.net`. Sem isso o browser bloqueia `rescheduleByPhone` (`Failed to fetch`).

## [2026-11-16] Nome do app de orçamentos

- Home: título do bloco `Orçamentos e Gestão`, hashtag `#OrcamentosEGestao`, legendas dos mockups.
- Títulos legais perfectgest-i (PT/EN/ES) usam o mesmo nome. URLs `/perfectgest-i-*` iguais.

## [2026-11-12] Soluções — card Agenda Barber no topo

- Bloco `Agenda Barber` acima do PerfectGest I em Soluções (App/Web).
- Play: `com.perfectgestdev.barber_hairdresser`; FAQ: `/barber-faq`.
- Assets: `barber_phone_agenda.png`, `barber_tablet_agenda.jpg`.

## [2026-11-12] Fotos do bloco ContabilGest

- Telemóvel: `contabil_phone_empresa.png` (1220×2712) e WebP.
- Tablet: `contabil_tablet_lancar.jpg` (1200×1920, retrato) e WebP. Moldura interna ajustada a essa proporção (174×278), sem virar paisagem.

## [2026-11-11] Regras do agendamento — pop no site

- Antes de Agendar: diálogo ~1/3 da altura, texto rolável («Li e aceito»).
- App deixa de mostrar o modal de regras no novo agendamento.

## [2026-11-11] Nomes visíveis dos apps

- App de orçamentos: nome visível `Orçamentos e Gestão` (`kProductPerfectGestIName`, Soluções, legendas, hashtag, títulos legais).
- App contábil: nome visível `ContabilGest` (vitrine, FAQ, funil, SEO e textos legais). Onde o texto citava a empresa, ficou Perfect Gest Dev.
- Marca do site, URLs, pacotes e Clínica III sem troca.

## [2026-11-11] Barber — versão no rodapé + sync na grade

- Rodapé Barber mostra `Versão` de `barber_site_version.dart` (espelho pubspec `1.0.0+1`).
- Botão «Sincronizar a Agenda» permanece junto a «Horários disponíveis».
- Branch: `cursor/agenda-realtime-sync-5533`.

## [2026-11-11] Agenda — sem poll; botão Sincronizar

- Removido `Timer.periodic` slots; grade só no load (pro/serviço/dia) + botão verde «Sincronizar a Agenda» (`Icons.sync`).
- `busyDay` continua `runQuery` do dia (custo ≈ D).
- Branch: `cursor/agenda-realtime-sync-5533`.

## [2026-11-11] Agenda custo — busyDay query do dia

- `barber_cloud.dart` `busyDay`: deixa de `_listCollection('appointments')`; `runQuery` `professionalId` + `startsAt` do dia (reads ≈ D).
- Listen JS adiado (não simples sem firebase_core); poll 2s + visibility mantidos.
- Branch: `cursor/agenda-realtime-sync-5533`.

## [2026-11-11] Agenda realtime — poll slots 2s + visibility

- `barber_hairdresser_page.dart`: `_slotsPoll` 20s → **2s**; `WidgetsBindingObserver` em `resumed` → `_reloadSlots`.
- Sem Firebase JS (site continua REST); app dayWatch fica no monorepo Barber.
- Branch: `cursor/agenda-realtime-sync-5533`.

## [2026-11-11] Render leads-api: ENOTFOUND do Postgres

- Warmup trata `getaddrinfo ENOTFOUND` no host `dpg-…-a`: tenta FQDN `*.oregon-postgres.render.com` e loga se a instância não existe (recriar BD + DATABASE_URL).

## [2026-11-10] Render leads-api: health sem esperar Postgres

- `/health` deixa de criar schema/pingar a BD (Failed ~15 min quando o Postgres free dorme). Warmup do schema após `listen`. `autoDeploy: false` no serviço API (push do site não redeploya a API).

## [2026-11-10] Agenda Barber — publicar políticas no pipeline static

- `spa-legal-paths.cjs` gera `barber-static-html` (como Contabil I / PerfectGest I)
- Publish: `scripts/publicar_politicas_agenda_barber.ps1` → `publish-web` → Auto-Deploy static (não Blueprint/leads-api)

## [2026-11-10] Agenda Barber — políticas Play + script publicar

- Slugs: `/barber-politica-privacidade`, `/barber-termos`, `/barber-exclusao-dados`, `/barber-faq`
- `scripts/barber-legal-data.cjs` + `barber-static-html.cjs` + `publicar_politicas_agenda_barber.ps1`
- `legal-routes.cjs` + `render.yaml` rewrites

## [2026-11-10] Barber — multi-loja path + Admin PerfectGest

- Rotas `/Barber_Hairdresser/{shopId}` e `/Barber_Admin/{shopId}`; legado exacto → `perfectgest_dev`.
- `BarberCloud.bindShop`; banner loja inactiva; `Barber_Shops_Admin` criar/listar/desactivar.
- Render wildcards `/*` + stub `Barber_Shops_Admin`; manifest scope `/Barber_Hairdresser/`.
- Publish: `scripts/publicar-multi-loja-barber-site.ps1` (branch `cursor/multi-loja-play-admin-5533`).

## [2026-11-09] Barber — WhatsApp OG + PWA manifest-barber

- `web/manifest-barber.json`: `start_url`/`scope` `/Barber_Hairdresser`; root `manifest.json` PerfectGest intacto.
- `spa-legal-paths.cjs`: so stubs Barber apontam `manifest-barber` + `og:image`/`twitter:image` = `https://perfectgestdev.com/barber-shop-logo.png`.
- `sync-barber-og-logo.cjs` + `web/barber-shop-logo.png` (logo shop Firestore → path estavel).
- `publicar-barber-paginas.ps1`: valida stub/manifest/logo; nota Manual Deploy se CDN antigo.
- Publish: `& "...\scripts\publicar-barber-paginas.ps1" -Branch cursor/share-whatsapp-pwa-51e0 -NoPause -Msg "share-whatsapp-pwa"`.

## [2026-11-09] Barber — foto produto data-URI na vitrine

- `_productThumb`: `data:image/` → `Image.memory` (antes só `Image.network` → sacola).
- Smoke: Firestore `imageUrl` data-URI + refresh → thumb; se `imageUrl` vazio → republicar no app com Foto.

## [2026-11-09] Barber — nome loja alto contraste

- Hero shop name: `#E8D9A8` 30px; Georgia + Times/serif + Inter/Arial (web não some).
- Avaliar: copy + nome opcional/`Anónimo` já em main (`cb2a189`).
- Manual Deploy Render após push (sem RENDER_DEPLOY_HOOK).

## [2026-11-09] Barber — Avaliar texto + nome opcional

- Copy: «Deixe sua opinião, ajude a melhorar nosso atendimento»; nome opcional → `Anónimo`.
- Rules app: `validReviewCreate` permite `authorName` vazio (size <= 80).
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout` + Manual Deploy Render se etag antigo.

## [2026-11-09] Barber — mensagem pós-Avaliar

- SnackBar Avaliar: «Avaliação enviada, Obrigado pela sua participação, Agradecemos a sua Preferencia!»
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "avaliar-obrigado"`.

## [2026-11-09] Barber — topo identidade logo+nome

- Hero: logo 176px (>144); nome da loja sempre visível Georgia/brass `#C9B87A` 28px (fallback serif).
- Preferência identidade: topo = logo + nome da barbearia.
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "barber-topo-identidade"`.

## [2026-11-09] Barber — gate publish PIX markers no JS

- `BarberPixEmv.jsPublishMarker` + `pending_payment` no `book()` para o Select-String do PS1 (dart2js tinha removido os literais).
- Prova local: `main.dart.js` contém BarberPixEmv + pending_payment + stockQty + Produtos.
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "agendar-pagar-loja-pix-gate"`.

## [2026-11-09] Barber — topo logo + nome vintage

- Hero: logo 144px; nome Georgia 22px cor brass/olive `#C9B87A` (identidade logo+nome).
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "barber-topo-logo-nome"`.

## [2026-11-09] Barber — Agendar/pagar + loja detalhe

- Agendar: labels «Escolha o Barbeiro/Cabelereira» / «Seu nome»; chips PIX agora / Dinheiro na hora (sem gate `clientAllowsCash`).
- PIX: «Fazer o pagamento» → QR EMV + anexar; Agendar cinza até comprovante; book com `paymentMethod` + receipt; confirmação com opt-in WA/ICS.
- Dinheiro: Agendar activo; `pay_at_shop` + `paymentMethod=cash`.
- Loja: foto/Ver detalhes → modal Comprar agora / Voltar; checkout com mesmo PIX QR+comprovante / dinheiro (WA automático, sem opt-in ICS).
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "agendar-pagar-loja"`.

## [2026-11-09] Barber — Avaliar + ver avaliações

- Form «Avaliar» (nome/nota/texto) → `submitReview` create `shops/.../reviews` `status:pending`.
- Link «ver avaliações» abre diálogo só `published`.
- Publish: `publicar-barber-paginas.ps1 -SkipCheckout -NoPause -Msg "avaliar-reviews-receipt"`.

## [2026-11-09] Barber — merge QR PIX + sync em main

- Integrado `cursor/qr-pix-agendamento-3933` + `cursor/sync-clientes-auditoria-ce1b` em `cursor/qr-pix-sync-main-a3c2`.
- `barber_cloud.dart`: PIX/`clientAllowsCash`/`paymentStatus`/`attachAppointmentReceipt` **e** `slot_*` / busy só `scheduled`.
- Gate publish: live exige também `BarberPixEmv` ou `pending_payment` (além stockQty/Produtos).

## [2026-11-09] Barber — QR PIX após agendar

- `BarberPro` + PIX/telefone; `clientAllowsCash(phone)`; `book()` grava `amountDue`/`paymentStatus`/`pixTxid`.
- Pós-Confirmar: QR EMV (`BarberPixEmv` + `qr_flutter`) ou «Pagamento na barbearia»; anexar comprovante → wa.me do barbeiro (pro phone, senão shop).
- Publish: `publicar-barber-paginas.ps1 -NoPause -Msg "qr-pix-agendamento"`.

## [2026-11-09] Barber — WhatsApp + .ics + dedupe produto órfão

- Após Confirmar horário: abre wa.me (loja ou telefone do cliente) com resumo; botão Adicionar ao calendário (.ics UID/DTSTART/DTEND/SUMMARY) + Reabrir WhatsApp.
- `listProducts`: dedupe por `localId` preferindo docs `prod_*`.
- Publish: `publicar-barber-paginas.ps1 -NoPause -Msg "wa-ics-orphan-product"`.

## [2026-11-09] Barber — sync anti-race book + busy completed

- `book()`: doc id estável `slot_{pro}_{startsAtUtcMs}` + HTTP 409 → «Horário acabou de ser ocupado».
- `busyDay`: só `status == scheduled` (completed/cancelled não bloqueiam slot).

## [2026-11-09] Barber — destravar deploy Render (loja+logo)

- Diagnostico: `origin/main` tip ainda sem `stockQty` no `build/web/main.dart.js` (blob 11:23); loja local/`checkout-loja-pix` ja tinha marcadores — push para `origin/main` nao tinha chegado.
- `publish-web.cjs`: prova stockQty+Produtos apos force-add; push mesmo sem commit novo; `RENDER_DEPLOY_HOOK` (POST) opcional; mensagem Manual Deploy se hook ausente.
- `publicar-barber-paginas.ps1`: confirma `origin/main` apos push; poll live ~5 min ate etag != 87d77e51 e stockQty+Produtos; timeout = exit 1 + Manual Deploy.

## [2026-11-09] Barber — handoff publish loja+logo live

- Working tree em `cursor/checkout-loja-pix-a6bc` (HEAD `cc040dc`, pushed). Fonte OK: `listProducts`, `_buildProductsVitrine` acima de Agendar, `isUsableLogoUrl`/`data:image`.
- Live ainda `main.dart.js` 11:23 UTC sem stockQty/Produtos — Marcos: `atualizar-barber-spa.ps1 -SkipCheckout -NoPause -Msg "loja-logo-live"` (default Branch do script = spa-rewrite; nao omitir `-SkipCheckout`).

## [2026-11-09] Barber — checkout PIX/dinheiro

- Comprar na vitrine → qty → checkout: PIX (entrega/retirada + comprovante) ou dinheiro (só retirada).
- `createOrder` em `shops/{id}/orders` + wa.me com resumo; shop lê `pixKey`/`whatsappPhone`/`pickupAddress`.

## [2026-11-09] Barber — vitrine produtos + logo no agendar

- Restaurado `listProducts` (`products`, `active != false`, `stockQty > 0`) + `_buildProductsVitrine()` acima de Agendar.
- Logo do shop: rejeita `logoUrl` igual à página de agendar; aceita https de imagem ou data URI; topo = logo + nome.

## [2026-11-09] Barber Admin — Auth UX

- `/Barber_Admin`: erros PT curtos; trim/lowercase; aviso typo gamil; convidar só com sessão; claim adminUid se vazio; signIn dono vs signUp convidado explícitos.

## [2026-11-08] Barber — multi-pro + admin

- IDs profissionais/serviços em string (cloud); rota `/Barber_Admin` para convidar emails (senha padrão).

## [2026-11-08] Barber — grade passo 30 min

- `SlotEngine.stepMinutes` padrão 30 (site alinhado ao app).

## [2026-11-08] Barber — busyDay hora local + recheck

- Timestamps com `toLocal()` na grade; `book` recusa overlap; poll ~20s enquanto agenda.

## [2026-11-08] Barber — site só livres + Voltar

- Grade pública: só `available`; mensagem sem horários; botão Voltar ao início (hero).

## [2026-11-08] Barber — slots alocados + nome

- `allocateMinutes` (blocos 30); grade com ocupados cinza + tarja do primeiro nome.

## [2026-11-08] Barber — REST sem plugin Firebase

- Screenshot: `PlatformException channel-error … FirebaseCoreHostApi.initializeCore` no Web.
- Fix: `BarberCloud` via Firestore REST (`http`) + remoção `firebase_core`/`cloud_firestore` do site.

## [2026-11-08] Barber — CSP Firestore + endurecimento cloud

- Causa: CSP `connect-src` sem Firestore → catálogo/serviço mortos no site.
- Fix: `web/index.html` + erros `BarberCloud.lastError` + cast `_asInt` + UI sem serviços.

## [2026-11-08] Barber — fix compile web

- Restaurado `import site_public_urls.dart` (`kBarberHairdresserPath`) — build:web:sync quebrava.

## [2026-11-08] Barber — apresentação + rodapé

- Hero: nome/logo/promo do Firestore + CTA Agendar; rodapé brasão + PerfectGest Dev uma vez.

## [2026-11-08] Barber — sem seta Início para o site

- Removido botão voltar/Início em `/Barber_Hairdresser` (serviço isolado, sem link à home PerfectGest).

## [2026-11-08] Barber — contraste / fontes invisíveis

- Causa: `GoogleFonts` (Libre Baskerville / Source Sans 3) com `allowRuntimeFetching=false` → glifos vazios no web.
- Fix: Inter + JetBrains Mono dos assets; cores `_text`/`_muted`/`_surface` mais claras.

## [2026-11-07] SPA /Barber_Hairdresser — rewrite Render

- Causa do 404 em produção: rota Flutter existia, mas faltava slug em `siteSpaPages`, stub `Barber_Hairdresser.html` e rewrite Render.
- `scripts/legal-routes.cjs`, `render.yaml`, `docs/RENDER_SPA_REWRITE.md` + stub via `spa-legal-paths`. Sem publish neste passo.

## [2026-10-30] /orcamento V 1.2.9

- Pop: totais sem caixa preta; banner PerfectGestDev no rodapé, metade do tamanho.

## [2026-10-30] /orcamento V 1.2.8

- Pop Preencher o orçamento: tarja carvão com banner PerfectGestDev e frase dourada. PDF/folha/WhatsApp sem banner.

## [2026-10-30] /orcamento V 1.2.7

- Box e guarda-corpos: nascem com temperado 8 mm; diferença vs 4 mm incolor (imbutido) já no valor inicial, sem negativo.

## [2026-10-29] Home: ContabilGest no topo

- Frase «novo sistema fiscal»; apresentação do ContabilGest abaixo; pergunta da nota fiscal depois.
- Soluções (App/Web) só com PerfectGest na base + Web.

## [2026-10-29] /orcamento V 1.2.6

- Página começa em 1 - Aberturas disponíveis (título maior).
- Cadastro e aberturas juntos no pop Preencher o orçamento; botão Salvar orçamento.

## [2026-10-29] /orcamento V 1.2.5

- Tela de entrada: quadro prata com título e Senha em carvão (letras visíveis).

## [2026-10-29] /orcamento V 1.2.4

- Tela de entrada: rótulo Senha sem corte (estilo próprio, padding).

## [2026-10-29] /orcamento V 1.2.3

- Botão PDF WhatsApp passou a Mensagem WhatsApp.
- Texto do WhatsApp com cliente, itens, valores e comissão.
- Registros enviam o mês aberto (01–31) e meses fechados por botão.

## [2026-10-29] /orcamento V 1.2.2

- Ver folha alinhada ao PDF; Comissão abaixo do Total (folha e PDF).

## [2026-10-29] /orcamento V 1.2.1

- Box e 3 guarda-corpos: vidro temperado 8 mm incolor pré-selecionado.
- Abrir/editar: id volta na rota, persiste na sessão; PUT 404 recria; falha avisa.

## [2026-10-29] /orcamento V 1.2.0

- Sessão HMAC (vendedor 112026 / adm 061972), Bearer 12 h.
- Preços R$/m² padrão no código; API só sobrepõe se > 0; sem PUT ao abrir.
- Orçamentos em documento completo no servidor; Abrir/editar; Salvar/folha/PDF WhatsApp no mesmo id.
