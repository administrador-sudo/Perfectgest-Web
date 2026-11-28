'use strict';
/**
 * Gerado por scripts/carnivoro-ia-sync-legal-from-md.cjs — não editar manualmente.
 * Fonte: CARNIVORO-IA-APP/docs (PT-BR).
 */
module.exports = {
  "product": "Scanner de Rótulo Carnívoro IA",
  "package": "com.perfectgest_carnivoro",
  "origin": "https://perfectgestdev.com",
  "pageSlugs": {
    "privacy": "carnivoro-ia-politica-privacidade",
    "terms": "carnivoro-ia-termos",
    "deletion": "carnivoro-ia-exclusao-dados",
    "faq": "carnivoro-ia-faq"
  },
  "header": {
    "pt": "Última atualização: 28 de novembro de 2026\nAplicativo: Scanner de Rótulo Carnívoro IA\nPacote Android: com.perfectgest_carnivoro\nControlador / desenvolvedor: PerfectGest\nContato: contato@perfectgestdev.com\n\nEsta Política descreve como o aplicativo trata dados pessoais, em conformidade com a Lei Geral de Proteção de Dados (LGPD — Lei nº 13.709/2018) e com os requisitos da Google Play Store (incluindo Data safety)."
  },
  "labels": {
    "pt": {
      "privacy": "Privacidade",
      "terms": "Termos",
      "deletion": "Exclusão de dados",
      "faq": "FAQ"
    }
  },
  "pages": {
    "privacy": {
      "slug": "carnivoro-ia-politica-privacidade",
      "titles": {
        "pt": "Política de Privacidade — Scanner de Rótulo Carnívoro IA"
      },
      "header": {
        "pt": "Última atualização: 28 de novembro de 2026\nAplicativo: Scanner de Rótulo Carnívoro IA\nPacote Android: com.perfectgest_carnivoro\nControlador / desenvolvedor: PerfectGest\nContato: contato@perfectgestdev.com\n\nEsta Política descreve como o aplicativo trata dados pessoais, em conformidade com a Lei Geral de Proteção de Dados (LGPD — Lei nº 13.709/2018) e com os requisitos da Google Play Store (incluindo Data safety)."
      },
      "sections": {
        "pt": [
          {
            "heading": "1. Resumo",
            "body": "O app é um assistente educacional para dieta carnívora e leitura de rótulos com apoio de inteligência artificial.\nPor padrão, não criamos conta de usuário e não operamos um servidor próprio que armazene o seu perfil.\n\nDados sensíveis de uso (preferências, chave de API) ficam no aparelho.\nQuando você usa o scanner de rótulos com a chave Gemini (BYOK), a imagem e/ou o texto do rótulo podem ser enviados ao provedor de IA (Google Gemini), sob a responsabilidade e a chave fornecidas por você."
          },
          {
            "heading": "2. Dados que podemos tratar",
            "body": "2.1 Dados armazenados apenas no aparelho\n\n<table class=\"compare-table\"><thead><tr><th>Dado</th><th>Finalidade</th><th>Base legal (LGPD)</th></tr></thead><tbody><tr><td>Preferências de dieta (ex.: porco, sementes, frutas low-carb)</td><td>Personalizar cardápio e avisos</td><td>Legítimo interesse / execução do serviço solicitado</td></tr><tr><td>Estado de onboarding e aceite de avisos legais</td><td>Cumprir obrigação de transparência</td><td>Consentimento / obrigação legal de informação</td></tr><tr><td>Chave de API Gemini (BYOK)</td><td>Autenticar chamadas de IA no seu nome</td><td>Consentimento; execução do recurso solicitado</td></tr><tr><td>Configurações locais do app</td><td>Funcionamento do produto</td><td>Legítimo interesse</td></tr></tbody></table>\n\nA chave de API é guardada em armazenamento seguro do sistema (ex.: mecanismo equivalente a Secure Store / Keystore do aparelho), sem envio aos servidores da PerfectGest.\n\n2.2 Dados processados sob sua ação (scanner)\n\nAo fotografar ou escolher uma imagem de rótulo:\n\n- o app acessa câmera e/ou galeria (permissão do sistema);\n- o conteúdo necessário à análise pode ser enviado à API Google Gemini usando a sua chave;\n- o resultado da análise é exibido no aparelho.\n\nA PerfectGest não opera o processamento da Gemini; o tratamento pelo Google segue as políticas do Google aplicáveis ao uso da API e à sua conta Google Cloud / AI Studio.\n\n2.3 Dados que NÃO coletamos de forma intencional\n\n- Nome completo, CPF, e-mail de cadastro no app (não há login obrigatório);\n- Localização GPS;\n- Contatos, microfone ou histórico de chamadas;\n- Dados de saúde clínicos (prontuário, exames) — o app não substitui atendimento médico;\n- Identificadores publicitários para remarketing pela PerfectGest.\n\n2.4 Dados técnicos possíveis via loja / dispositivo\n\nA Google Play e o sistema Android podem gerar estatísticas agregadas de instalação, crashes e desempenho. Esses dados são tratados conforme as políticas da Google e do fabricante do aparelho, fora do controle operacional direto deste aplicativo."
          },
          {
            "heading": "3. Finalidades",
            "body": "Usamos os dados locais e o fluxo de scanner apenas para:\n\n1. Exibir cardápio e conteúdos educacionais personalizados pelas chaves que você ativa;\n2. Analisar rótulos nutricionais com IA, quando você solicita;\n3. Guardar sua chave Gemini no aparelho para reutilização;\n4. Cumprir avisos legais (disclaimer médico e esta política).\n\nNão vendemos dados pessoais.\nNão usamos os dados do scanner para treinar modelos da PerfectGest."
          },
          {
            "heading": "4. Compartilhamento",
            "body": "<table class=\"compare-table\"><thead><tr><th>Destinatário</th><th>O quê</th><th>Quando</th></tr></thead><tbody><tr><td>Google (Gemini API)</td><td>Imagem/texto do rótulo e metadados técnicos da chamada</td><td>Só quando você usa o scanner com chave BYOK</td></tr><tr><td>PerfectGest</td><td>Em regra, nenhum dado de conteúdo do app</td><td>Salvo se você nos enviar voluntariamente por e-mail de suporte</td></tr><tr><td>Autoridades</td><td>Dados que estiverem sob nosso alcance</td><td>Se houver obrigação legal</td></tr></tbody></table>\n\nNão há rede de anúncios de terceiros integrada pela PerfectGest neste app."
          },
          {
            "heading": "5. Armazenamento e retenção",
            "body": "- Preferências e chave API: permanecem no aparelho até você apagar os dados do app, desinstalar ou usar a função de exclusão (quando disponível na interface).\n- Imagens do scanner: tratadas no fluxo da análise; o app não mantém um “histórico em nuvem” da PerfectGest.\n- Cópias eventualmente retidas pelo Google Gemini: sujeitas às políticas e prazos do Google."
          },
          {
            "heading": "6. Segurança",
            "body": "Adotamos medidas razoáveis alinhadas ao estado da arte para apps móveis:\n\n- armazenamento local da chave em cofre do sistema;\n- comunicação HTTPS com a API de IA;\n- princípio da minimização (só o necessário ao recurso).\n\nNenhum sistema é 100% seguro; o uso da sua chave Gemini e o conteúdo enviado à API são de sua responsabilidade."
          },
          {
            "heading": "7. Crianças e adolescentes",
            "body": "O app não é destinado a menores de 13 anos e não coleta dados de crianças de forma consciente. Se identificar uso indevido, entre em contato para orientação de exclusão no aparelho."
          },
          {
            "heading": "8. Direitos do titular (LGPD)",
            "body": "Você pode, conforme a lei:\n\n- confirmar a existência de tratamento;\n- acessar e corrigir dados que estejam no aparelho (via ajustes do app / sistema);\n- solicitar eliminação (ver Política de Exclusão de Dados);\n- revogar consentimentos (desligar recursos, apagar chave, desinstalar);\n- informar-se sobre compartilhamentos (esta Política).\n\nPedidos por e-mail: contato@perfectgestdev.com (assunto: “LGPD — Scanner Carnívoro”)."
          },
          {
            "heading": "9. Transferência internacional",
            "body": "O uso da API Gemini pode implicar processamento em infraestruturas do Google fora do Brasil. Ao fornecer a chave e usar o scanner, você declara ciência desse fluxo."
          },
          {
            "heading": "10. Alterações",
            "body": "Podemos atualizar esta Política. A data no topo indica a versão vigente. Mudanças relevantes poderão ser destacadas no app ou no site de publicação."
          },
          {
            "heading": "11. Contato do controlador",
            "body": "PerfectGest\nE-mail: contato@perfectgestdev.com\nApp: Scanner de Rótulo Carnívoro IA (com.perfectgest_carnivoro)"
          }
        ]
      }
    },
    "terms": {
      "slug": "carnivoro-ia-termos",
      "titles": {
        "pt": "Termos de Uso — Scanner de Rótulo Carnívoro IA"
      },
      "header": {
        "pt": "Última atualização: 28 de novembro de 2026\nAplicativo: Scanner de Rótulo Carnívoro IA\nPacote Android: com.perfectgest_carnivoro\nDesenvolvedor: PerfectGest\nContato: contato@perfectgestdev.com\n\nAo instalar ou usar o aplicativo, você concorda com estes Termos e com a Política de Privacidade. Se não concordar, não utilize o app."
      },
      "sections": {
        "pt": [
          {
            "heading": "1. Objeto do serviço",
            "body": "O app oferece conteúdos e ferramentas de natureza educacional e informativa relacionados a:\n\n- cardápio e orientações gerais de estilo carnívoro;\n- personalização por preferências (ex.: inclusão de porco, sementes ou frutas low-carb);\n- leitura assistida de rótulos nutricionais com inteligência artificial (Gemini), mediante chave fornecida por você (BYOK);\n- guias práticos (ex.: sebo / gorduras animais), quando disponíveis.\n\nNão é consultório, nutricionista, médico, farmacêutico nem serviço de emergência."
          },
          {
            "heading": "2. Aviso médico (obrigatório)",
            "body": "1. As informações não substituem avaliação, diagnóstico ou tratamento por profissional de saúde habilitado.\n2. Dietas restritivas (incluindo carnívora) podem ser inadequadas a gestantes, lactantes, crianças, adolescentes, pessoas com doenças pré-existentes, histórico alimentar sensível ou em uso de medicação.\n3. Em caso de sintomas, dúvida clínica ou necessidade nutricional, procure um profissional.\n4. O uso do scanner de rótulos é auxiliar; sempre confira o rótulo original do produto e eventuais alergênicos.\n5. Erros de IA, OCR, iluminação da foto ou rótulos incompletos podem gerar respostas incorretas.\n\nAo continuar, você declara ter lido e compreendido este aviso."
          },
          {
            "heading": "3. Elegibilidade",
            "body": "- Uso destinado a pessoas com capacidade legal para aceitar estes Termos.\n- Não direcionado a menores de 13 anos.\n- Você é responsável pelo uso do aparelho e da sua chave de API."
          },
          {
            "heading": "4. Conta e chave Gemini (BYOK)",
            "body": "1. O app pode funcionar sem conta PerfectGest.\n2. Recursos de IA exigem chave de API Google Gemini inserida por você.\n3. A chave é pessoal; não compartilhe com terceiros.\n4. Custos, cotas, bloqueios e políticas da API são de responsabilidade do provedor (Google) e da sua conta.\n5. A PerfectGest não se obriga a manter o mesmo modelo, endpoint ou provedor de IA indefinidamente; mudanças razoáveis podem ocorrer em atualizações."
          },
          {
            "heading": "5. Licença de uso",
            "body": "Concedemos licença pessoal, não exclusiva, intransferível e revogável para usar o app conforme estes Termos.\nÉ proibido:\n\n- engenharia reversa abusiva além do permitido por lei;\n- redistribuir o app como se fosse seu;\n- usar o app para fraude, spam, violação de direitos de terceiros ou análise ilícita de dados;\n- tentar burlar medidas de segurança ou limites da API.\n\nMarcas, layout, textos, cardápios e código pertencem à PerfectGest ou a licenciantes, salvo indicação em contrário."
          },
          {
            "heading": "6. Conteúdo gerado e cardápio",
            "body": "Sugestões de refeições, ingredientes e análises de rótulos são orientativas.\nVocê é responsável por validar adequação ao seu contexto (saúde, alergias, religião, orçamento, legislação local de rotulagem).\n\nChaves de inclusão (porco, sementes, frutas) alteram o protocolo estrito; o app pode exibir alertas — cabe a você decidir ativá-las."
          },
          {
            "heading": "7. Permissões do aparelho",
            "body": "O app pode solicitar:\n\n- Câmera — fotografar rótulos;\n- Fotos/galeria — escolher imagem de rótulo;\n- Internet — chamar a API Gemini quando o scanner for usado.\n\nVocê pode negar permissões; recursos dependentes ficarão limitados."
          },
          {
            "heading": "8. Disponibilidade e alterações",
            "body": "O app é fornecido “no estado em que se encontra”.\nPodemos corrigir bugs, alterar telas, descontinuar funções ou exigir atualização mínima do sistema.\nIndisponibilidade da API Google, da Play Store ou da rede não gera obrigação de indenização pela PerfectGest além do exigido por lei cogente."
          },
          {
            "heading": "9. Limitação de responsabilidade",
            "body": "Na máxima extensão permitida pela lei brasileira:\n\n1. A PerfectGest não responde por danos decorrentes de decisões alimentares, de saúde ou de compra tomadas com base no app.\n2. Não garantimos precisão absoluta das respostas de IA nem disponibilidade contínua.\n3. Responsabilidade por uso indevido da chave API, vazamento da chave ou cobranças do Google é sua.\n4. Em qualquer hipótese, a responsabilidade agregada da PerfectGest relacionada ao app limita-se, quando aplicável, ao valor efetivamente pago por você à PerfectGest pelo app no período de 12 meses anteriores ao evento (hoje o app pode ser gratuito — nesse caso, a limitação observa o mínimo legal).\n\nNada nestes Termos exclui direitos do consumidor que não possam ser afastados por contrato."
          },
          {
            "heading": "10. Privacidade e exclusão",
            "body": "O tratamento de dados segue a Política de Privacidade.\nPara apagar dados locais, consulte a Política de Exclusão de Dados."
          },
          {
            "heading": "11. Compras e loja",
            "body": "Se o app for distribuído pela Google Play, aplicam-se também os termos da Google relativos a instalação, pagamento (se houver) e reembolso.\nA PerfectGest pode oferecer versões futuras pagas, assinaturas ou recursos premium — condições específicas serão informadas na listagem."
          },
          {
            "heading": "12. Rescisão",
            "body": "Você pode parar de usar e desinstalar a qualquer momento.\nPodemos suspender o acesso a recursos se houver violação destes Termos, risco de segurança ou exigência legal."
          },
          {
            "heading": "13. Lei aplicável e foro",
            "body": "Regem-se pela legislação da República Federativa do Brasil.\nFica eleito o foro do domicílio do usuário consumidor, quando a lei assim determinar; nos demais casos, foro da comarca do estabelecimento do desenvolvedor, salvo regra imperativa diversa."
          },
          {
            "heading": "14. Contato",
            "body": "Dúvidas sobre estes Termos: contato@perfectgestdev.com\nAssunto sugerido: “Termos — Scanner Carnívoro”."
          }
        ]
      }
    },
    "deletion": {
      "slug": "carnivoro-ia-exclusao-dados",
      "titles": {
        "pt": "Política de Exclusão de Dados — Scanner de Rótulo Carnívoro IA"
      },
      "header": {
        "pt": "Última atualização: 28 de novembro de 2026\nAplicativo: Scanner de Rótulo Carnívoro IA\nPacote Android: com.perfectgest_carnivoro\nDesenvolvedor: PerfectGest\nContato: contato@perfectgestdev.com\n\nEste documento atende às exigências da Google Play sobre transparência na exclusão de dados do usuário e à LGPD (direito de eliminação)."
      },
      "sections": {
        "pt": [
          {
            "heading": "1. Como este app guarda dados",
            "body": "O aplicativo não exige criação de conta na PerfectGest.\nOs dados de uso relevantes (preferências de dieta, aceite de avisos, chave de API Gemini BYOK) ficam armazenados localmente no aparelho.\n\nA PerfectGest não mantém, por padrão, um banco de dados em nuvem com o seu perfil deste app.\n\nQuando você usa o scanner de rótulos, o conteúdo enviado à Google Gemini (com a sua chave) pode ser tratado conforme as políticas do Google. A exclusão desses registros no lado Google deve ser feita pelos canais do próprio Google / da sua conta da API, quando aplicável."
          },
          {
            "heading": "2. Como excluir os dados no aparelho (método principal)",
            "body": "Opção A — Limpar dados do aplicativo (recomendado)\n\n1. Abra Configurações do Android.\n2. Vá em Apps → Scanner de Rótulo Carnívoro IA.\n3. Toque em Armazenamento.\n4. Escolha Limpar dados / Limpar armazenamento (e, se desejar, Limpar cache).\n\nIsso remove preferências locais e a chave de API guardada no app.\n\nOpção B — Desinstalar o aplicativo\n\n1. Desinstale Scanner de Rótulo Carnívoro IA.\n2. Os dados locais do app são removidos com a desinstalação (exceto cópias que o sistema ou backups do fabricante tenham feito fora do app — gerencie backups nas configurações do aparelho/Google).\n\nOpção C — Exclusão pela interface do app (quando disponível)\n\nSe a tela de Ajustes oferecer botão do tipo “Apagar dados locais” / “Remover chave Gemini”:\n\n1. Abra o app → Ajustes.\n2. Remova a chave Gemini e/ou confirme a exclusão dos dados locais.\n3. Se necessário, complete com a Opção A."
          },
          {
            "heading": "3. Conta de usuário na PerfectGest",
            "body": "Como não há conta obrigatória neste app:\n\n- não existe “excluir conta PerfectGest do Scanner” no sentido de login in-app;\n- a exclusão efetiva é a limpeza local / desinstalação descrita acima.\n\nSe no futuro for introduzido login, esta Política será atualizada com o fluxo de exclusão de conta em até o prazo exigido pela Play Store."
          },
          {
            "heading": "4. Pedido por e-mail",
            "body": "Se precisar de confirmação ou orientação:\n\n1. Envie e-mail para contato@perfectgestdev.com.\n2. Assunto: “Exclusão de dados — Scanner Carnívoro”.\n3. Informe: modelo do aparelho, versão do Android e, se souber, versão do app.\n4. Não envie a sua chave de API Gemini no e-mail.\n\nPrazo de resposta: até 30 dias, conforme razoabilidade da LGPD e da Play Store para apps sem conta em nuvem.\nNa prática, a exclusão dos dados locais é imediata quando você limpa o armazenamento ou desinstala."
          },
          {
            "heading": "5. O que não podemos apagar diretamente",
            "body": "<table class=\"compare-table\"><thead><tr><th>Item</th><th>Motivo</th></tr></thead><tbody><tr><td>Logs/estatísticas da Google Play</td><td>Controlados pela Google</td></tr><tr><td>Histórico de uso da API Gemini na sua conta Google</td><td>Controlado por você/Google</td></tr><tr><td>Backups do aparelho (Google One, fabricante, etc.)</td><td>Controlados por você nas configs de backup</td></tr></tbody></table>"
          },
          {
            "heading": "6. Relação com a Play Console (Data safety)",
            "body": "Na declaração de segurança de dados da Play, indique de forma coerente com esta política:\n\n- dados principais no dispositivo;\n- ausência de conta obrigatória;\n- possível envio de imagem/texto de rótulo ao Google Gemini apenas no uso do scanner com chave do usuário;\n- exclusão disponível via limpeza de dados / desinstalação / pedido por e-mail."
          },
          {
            "heading": "7. Contato",
            "body": "PerfectGest — contato@perfectgestdev.com\nApp: Scanner de Rótulo Carnívoro IA (com.perfectgest_carnivoro)"
          }
        ]
      }
    },
    "faq": {
      "slug": "carnivoro-ia-faq",
      "titles": {
        "pt": "FAQ — Scanner de Rótulo Carnívoro IA"
      },
      "header": {
        "pt": "Última atualização: 28 de novembro de 2026\nPacote: com.perfectgest_carnivoro\nSuporte: contato@perfectgestdev.com"
      },
      "sections": {
        "pt": [
          {
            "heading": "Geral — O que é o aplicativo?",
            "body": "Assistente educacional para estilo de alimentação carnívora, com cardápio personalizável e scanner de rótulos apoiado por IA (Google Gemini), usando a sua chave (BYOK)."
          },
          {
            "heading": "Geral — O app substitui nutricionista ou médico?",
            "body": "Não. Conteúdo informativo apenas. Decisões de saúde devem ser feitas com profissional habilitado."
          },
          {
            "heading": "Geral — Qual o nome na Play Store / no aparelho?",
            "body": "Scanner de Rótulo Carnívoro IA (com.perfectgest_carnivoro)."
          },
          {
            "heading": "Conta, privacidade e exclusão — Preciso criar conta?",
            "body": "Não há login obrigatório na PerfectGest."
          },
          {
            "heading": "Conta, privacidade e exclusão — Onde fica a minha chave Gemini?",
            "body": "Somente no aparelho, em armazenamento seguro do app. Não enviamos a chave para servidores da PerfectGest."
          },
          {
            "heading": "Conta, privacidade e exclusão — Vocês veem as fotos dos meus rótulos?",
            "body": "A PerfectGest não opera um servidor de fotos deste app. Quando você escaneia, a imagem/texto pode ir à API Google Gemini com a sua chave. Veja a <a href=\"/carnivoro-ia-politica-privacidade\">Política de Privacidade</a>."
          },
          {
            "heading": "Conta, privacidade e exclusão — Como apago meus dados?",
            "body": "Limpe o armazenamento do app nas configurações do Android ou desinstale. Detalhes: <a href=\"/carnivoro-ia-exclusao-dados\">Política de Exclusão de Dados</a>."
          },
          {
            "heading": "Conta, privacidade e exclusão — Vocês vendem meus dados?",
            "body": "Não."
          },
          {
            "heading": "Scanner e IA — O que é BYOK?",
            "body": "Bring Your Own Key: você cria e cola a chave da API Gemini (Google AI Studio / Cloud). O app usa essa chave só no dispositivo."
          },
          {
            "heading": "Scanner e IA — Por que o scanner pede câmera e fotos?",
            "body": "Para fotografar ou selecionar o rótulo nutricional. Sem permissão, o recurso não funciona."
          },
          {
            "heading": "Scanner e IA — A análise do rótulo pode errar?",
            "body": "Sim. Iluminação, foco, fontes pequenas, alegações enganosas no rótulo ou falhas de IA podem gerar erro. Confira sempre o produto físico."
          },
          {
            "heading": "Scanner e IA — O app diz se o produto é “aprovado carnívoro”?",
            "body": "Pode classificar de forma orientativa (ex.: alinhado ao protocolo estrito ou dependente de chaves como porco/semente/fruta). Isso não é laudo laboratorial nem garantia de adequação individual."
          },
          {
            "heading": "Scanner e IA — Tenho custo ao usar a Gemini?",
            "body": "Possivelmente, conforme cotas e preços do Google na sua conta. A PerfectGest não fatura o uso da API Gemini no modelo BYOK."
          },
          {
            "heading": "Cardápio e chaves de dieta — O que são as chaves Porco / Sementes / Frutas?",
            "body": "Interruptores que incluem opções fora do protocolo carnívoro estrito, em micro-porções ou derivados suínos, conforme o cardápio. O app avisa que isso foge do estrito."
          },
          {
            "heading": "Cardápio e chaves de dieta — As receitas com sementes são inventadas?",
            "body": "As inclusões usam combinações culinárias tradicionais (ex.: crosta de nozes, gergelim em peixe, cânhamo em ovos, amaranto estourado) em micro-porção — veja o cardápio no app."
          },
          {
            "heading": "Cardápio e chaves de dieta — Posso usar só sebo e manteiga?",
            "body": "Sim; o guia de sebo e as receitas enfatizam gorduras animais e evitam óleo vegetal."
          },
          {
            "heading": "Instalação e Play Store — Por que o pacote mudou?",
            "body": "A listagem Flutter atual usa com.perfectgest_carnivoro. Isso é um identificador de aplicativo na Play; não é o mesmo pacote de versões antigas com outro ID."
          },
          {
            "heading": "Instalação e Play Store — O app pede localização ou microfone?",
            "body": "Não faz parte do desenho do produto. Permissões focadas: câmera, imagens e internet para a API."
          },
          {
            "heading": "Instalação e Play Store — Como atualizo?",
            "body": "Pela Google Play, quando houver nova versão publicada."
          },
          {
            "heading": "Instalação e Play Store — Onde estão os documentos legais completos?",
            "body": "Pasta docs/ deste projeto (e, na Play, o link HTTPS público da privacidade):\n\n- <a href=\"/carnivoro-ia-politica-privacidade\">Política de Privacidade</a>\n- <a href=\"/carnivoro-ia-exclusao-dados\">Política de Exclusão de Dados</a>\n- <a href=\"/carnivoro-ia-termos\">Termos de Uso</a>"
          },
          {
            "heading": "Problemas comuns — “Chave inválida” / erro da Gemini",
            "body": "Confira se a chave está correta, se a API está ativa na conta Google e se há cota/faturamento. Gere nova chave se necessário e substitua em Ajustes."
          },
          {
            "heading": "Problemas comuns — Build / instalação USB",
            "body": "Use os scripts oficiais do projeto (APK local). Suporte técnico de build: canal interno PerfectGest."
          },
          {
            "heading": "Problemas comuns — Quero reportar um bug",
            "body": "E-mail: contato@perfectgestdev.com — assunto “Bug — Scanner Carnívoro”, com modelo do celular, versão do Android e passos para reproduzir. Não envie a chave API."
          }
        ]
      }
    }
  }
};
