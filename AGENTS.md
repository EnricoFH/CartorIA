# CartorIA — instruções para agentes de desenvolvimento

## 1. Objetivo e modo de trabalho

CartorIA é um projeto acadêmico de Desenvolvimento para Dispositivos Móveis do curso de ADS do SENAI. O aplicativo pretende facilitar solicitações de serviços cartorários, documentos e agendamentos. O estudante está aprendendo Flutter/Dart e precisa compreender o código para apresentá-lo. Responda em português brasileiro.

- Antes de editar, leia os arquivos reais do projeto, o pubspec.yaml e os testes. O estado descrito aqui é um histórico, não uma garantia do estado atual.
- Trabalhe em etapas pequenas. Explique o objetivo, arquivos afetados, alterações e como testar. Aguarde confirmação antes de passar à próxima funcionalidade. Não gere o projeto inteiro de uma vez.
- Preserve a interface e funcionalidades existentes; não substitua blocos inteiros sem necessidade. Confira assinaturas, imports e chamadas antes de editar.
- Priorize os critérios obrigatórios da avaliação, não funcionalidades extras. Evite refatorações e atualizações de SDK desnecessárias.
- Execute análise e testes pertinentes quando possível; informe resultados reais, erros e limitações. Não declare funcionalidade concluída sem validação.
- Atualize a seção de progresso deste arquivo após cada etapa validada. Não registre senhas, tokens ou dados pessoais reais.

## 2. Avaliação acadêmica

Conforme o enunciado Trabalho Final — Entrega 2, a nota total é 8,5: coletiva 5,5 e individual 3,0.

| Critério coletivo | Pontos |
|---|---:|
| Quatro CRUDs funcionais (cadastro, listagem, edição e exclusão) | 1,5 |
| Cubit para gerenciamento de estados e telas que reagem às alternâncias | 1,5 |
| Offline-first, alterações locais e API, sincronismo após uso offline | 1,5 |
| Pelo menos um recurso nativo do sistema operacional móvel | 1,0 |

A nota individual (3,0) avalia clareza e conhecimento do código. Apresentação sem slides, diretamente no aplicativo e código, máximo 10 minutos; todos os integrantes devem explicar trechos do código. Roteiro obrigatório: demonstração; arquitetura e estados; camada de dados/API e offline-first; recurso nativo. O professor concedeu nova oportunidade para concluir o trabalho. Prazo exato não informado.

## 3. Proposta funcional (planejamento anterior, não implementação confirmada)

Perfis: Cidadão (solicita serviços, anexa documentos, agenda e consulta assistente) e Escrevente (lista e valida solicitações). Serviços: certidões de nascimento, casamento e óbito; procuração; reconhecimento de firma com atendimento presencial. Assistente de IA planejado para orientar sobre serviços/documentos, consultar pedidos próprios e auxiliar no preenchimento. Não assina documentos nem substitui validação humana. Use dados fictícios; não exponha dados de outros cidadãos.

### Entidades e CRUDs

- Cidadão: id, nome, CPF fictício, telefone, email, perfil. Cadastro, listagem/consulta, edição, exclusão somente se não houver solicitações ativas.
- Solicitação: id, tipoServico, status, cidadaoId, envolvidoId opcional. Cadastro, listagem/filtro por status, edição e exclusão de rascunhos. Acompanhar status; envio para análise depende de conexão (planejado).
- Documento: id, cidadaoId, tipo e arquivo. O cidadão cadastra imagens na biblioteca pessoal, seleciona documentos existentes ao criar ou editar pedidos e pode substituir ou excluir fotos. OCR permanece planejado.
- Agendamento: id, solicitacaoId, data e hora, status. Criar, listar, reagendar, cancelar.
- Campos comuns planejados: criadoEm, atualizadoEm, excluido, sincronizado. Exclusão lógica para sincronizar remoções posteriormente.
- Relações: Cidadão 1:N Solicitação e 1:N Documento; Solicitação referencia até dois documentos do cidadão (um RG e outro documento) e tem 1:N Agendamento planejado. Há uma referência opcional a outro cidadão envolvido (ex.: procuração).

## 4. Arquitetura e tecnologias

Flutter + Dart, Material, flutter_bloc (Cubit). Separar modelos, páginas, Cubits/estados e camada de dados. Cubits previstos: SolicitacaoCubit, CidadaoCubit, DocumentoCubit, AgendamentoCubit; AssistenteCubit opcional. Estados locais puramente visuais podem usar setState. Cubit recebe chamadas de métodos, aplica/coordena regras de negócio e emite estados; widgets observam estados via BlocBuilder/BlocConsumer; BlocProvider fornece instâncias. Em arquitetura mais completa, repositórios cuidam do acesso a dados.

Persistência nativa: SQLite + Drift. A API de sincronização usa FastAPI e PostgreSQL e tem execução local com Docker Compose.

### Offline-first

UI lê dados locais; operações gravam primeiro no banco local, marcam registros como pendentes (sincronizado=false). Sincronização envia pendências e recebe mudanças remotas quando houver conexão. Só marcar como sincronizado após confirmação do servidor; manter pendências em falhas. Estratégia prevista: alteração mais recente por atualizadoEm, exceto status da solicitação, cuja autoridade é o servidor. Tratar conflitos, exclusões lógicas e relações entre entidades. Usar identificadores estáveis antes de sincronizar (o ID temporal atual é provisório).

Offline previsto: consultas, criação/edição de rascunhos, anexos e OCR local, agendamentos pendentes de confirmação, requisitos de documentos em cache. Online: IA, envio para análise e recebimento de status remoto. Uma lista em memória não satisfaz offline-first. Testar persistência após reinício e sincronização após reconexão.

Rotas implementadas: `GET /health`, `PUT /sync`, `GET /sync` e `PATCH /pedidos/{id}/status`. Login, cadastro, documentos e agendamentos são operados no app local. O contrato de sincronização está em `backend/README.md`.

### Recurso nativo

A galeria e a câmera usam image_picker. Em dispositivos com sistema de arquivos, o app copia a imagem para o próprio diretório de suporte, obtido com path_provider, e o catálogo local é guardado no SQLite. OCR local permanece planejado.

## 5. Ambiente e histórico técnico

- Windows, VS Code. Projeto no computador pessoal: C:\Users\enric\Estudos\Curso\CartorIA. Use a pasta efetivamente aberta, sem depender desse caminho absoluto.
- Última execução confirmada (06/12/2026): Flutter 3.50.1 stable, Dart 3.14.0, DevTools 2.61.0; flutter pub get bem-sucedido; flutter analyze sem erros, com aviso informativo de depreciação de package:flutter/material.dart sugerindo material_ui. Manter import atual por enquanto; não migrar automaticamente. Chrome executou normalmente antes das últimas edições.
- Android SDK havia sido configurado e flutter doctor estava OK no computador pessoal; verificar novamente antes de testes Android.
- No laboratório, SDK em C:/src/flutter tinha proprietário diferente. Solução aplicada: git config --global --add safe.directory C:/src/flutter (somente se instalação confiável). Dart do laboratório era 3.9.2, incompatível com ^3.14.0; foi sugerida redução da constraint para ^3.9.2 naquele ambiente, sem confirmação de sucesso. Não alterar SDK compartilhado nem presumir compatibilidade. Conferir pubspec atual.
- Teste padrão referenciava MyApp inexistente; foi orientado substituir por teste da classe CartorIA, verificando textos CartorIA e Entrar. Teste revelou RenderFlex overflow de 91 px na linha 228; Row de cadastro substituído por Wrap com alinhamento central (confirmado visualmente no código). Resultado final do teste não foi fornecido; executar novamente.

## 6. Código existente e progresso (último estado relatado)

Estrutura confirmada antes das últimas edições:

```
lib/
  main.dart
  models/solicitacao.dart
  cubits/solicitacao_cubit.dart
  cubits/solicitacao_state.dart
test/widget_test.dart
pubspec.yaml
```

### main.dart

CartorIA (StatelessWidget) configura MaterialApp, tema azul (0xFF174A70), tela LoginPage. O login verifica e-mail e senha com o CidadaoCubit antes de abrir HomePage. No aplicativo nativo, as contas locais são gravadas em SQLite com Drift. A conta de demonstração continua disponível. A HomePage tem navegação inferior Início, Pedidos, Documentos e Perfil. Os cartões de serviços abrem o formulário de solicitações, e o cartão do assistente exibe um aviso de desenvolvimento. O Perfil mostra os dados da sessão e permite sair.

### models/solicitacao.dart

Classe Solicitacao com campos final: String id, tipoServico, status, cidadaoId; String? envolvidoId; DateTime criadoEm, atualizadoEm; bool excluido, sincronizado. Defaults: Rascunho, false, false. copyWith permite alterar tipoServico, status, atualizadoEm, excluido, sincronizado preservando os demais campos. Modelo imutável por atribuição; copyWith retorna nova instância.

### cubits/solicitacao_state.dart

Classe abstrata SolicitacaoState e subclasses SolicitacaoInicial, SolicitacaoCarregando, SolicitacaoCarregada (List<Solicitacao> solicitacoes), SolicitacaoErro (String mensagem).

### cubits/solicitacao_cubit.dart

SolicitacaoCubit extends Cubit<SolicitacaoState>, começa em SolicitacaoInicial. Lista privada final List<Solicitacao> _solicitacoes = []; dados em memória.

- listar(): emite SolicitacaoCarregando e SolicitacaoCarregada com registros não excluídos, usando where/toList. Operação síncrona.
- cadastrar({required String tipoServico, required String cidadaoId}): cria objeto com ID baseado em microsecondsSinceEpoch, datas atuais, adiciona à lista, chama listar().
- editar({required String id, required String tipoServico}): busca registro não excluído; emite erro se inexistente ou status diferente de Rascunho; usa copyWith, atualiza data e sincronizado=false; lista novamente.
- excluir(String id): mesmas verificações; copyWith(excluido:true, atualizadoEm:DateTime.now(), sincronizado:false); lista novamente.

### Interface de solicitações: lib/pages/solicitacoes_page.dart

A página usa tipos de serviço, diálogo de cadastro/edição, confirmação de exclusão, BlocConsumer, menu de ações para rascunhos e botão Nova solicitação. O Cubit associa novos pedidos à conta ativa e verifica a titularidade ao listar, editar e excluir. Em erro, o listener mostra SnackBar e chama listar().

Também foi orientado importar flutter_bloc, SolicitacaoCubit e SolicitacoesPage no main.dart e envolver CartorIA em BlocProvider(create: (_) => SolicitacaoCubit()..listar(), child: const CartorIA()). Verificar se isso foi feito. Testes que instanciam CartorIA diretamente podem precisar de provider ao testar navegação.

**Estado verificado:** a aba Pedidos usa `const SolicitacoesPage()`. O `MultiBlocProvider` em `main()` inicia o Cubit com `listar()`. A pasta `lib/Pages` foi padronizada para `lib/pages`, de acordo com o import. O teste de widget usa `main()` para validar a integração com o provider.

## 7. Etapa validada: CRUD visual de Solicitações

1. `flutter analyze --no-pub` reportou três avisos informativos de depreciação do import de Material e nenhum erro.
2. `flutter test --no-pub` passou nos dois testes. O teste do CRUD cobre login, abertura de Pedidos, cadastro de dois rascunhos, edição de um, exclusão do outro e volta à lista após visitar Documentos e Perfil.
3. `flutter run -d chrome --no-pub` iniciou o aplicativo no Chrome. A tentativa com `flutter test --no-pub --platform chrome` travou no iframe do executor antes de rodar os casos. O fluxo de CRUD foi validado pelos testes de widget no executor padrão. Os registros do Cubit se perdem ao reiniciar o aplicativo.
4. Os cartões do Início abrem o formulário com opções restritas ao serviço selecionado. Solicitar certidão oferece nascimento, casamento e óbito. Procuração e Reconhecimento de firma têm tipos fixos. O botão Nova solicitação na aba Pedidos oferece os cinco serviços. Ao salvar pelo Início, a aba Pedidos exibe o novo rascunho. Ao cancelar, a aba Início continua aberta.
5. `flutter test --no-pub` passou nos três testes, que conferem as opções de cada cartão, o cancelamento, a criação pela tela Inicial e os cinco serviços em Pedidos. A análise reportou os mesmos três avisos informativos de Material, sem erros.
6. Aguardar confirmação do estudante para escolher a próxima funcionalidade.

## 8. Roadmap e registro de progresso

- [x] Ambiente pessoal configurado e projeto criado.
- [x] Login demonstrativo, tela inicial e navegação (confirmados antes das últimas edições).
- [x] flutter_bloc instalado; modelo, estados e lógica de CRUD de Solicitação criados.
- [x] Integração visual do CRUD de Solicitações validada por testes de widget.
- [x] Cadastro pela tela de login, sessão local, perfil próprio e vínculo com pedidos.
- [x] Edição de nome, telefone e e-mail do próprio cadastro.
- [x] Exclusão do próprio cadastro, com confirmação e bloqueio enquanto houver solicitações ativas.
- [x] Cadastro de imagens pela galeria e listagem na biblioteca pessoal.
- [x] Seleção de RG e outro documento no cadastro e edição de pedidos, com opção de remover o vínculo.
- [x] Substituição e remoção de arquivos da biblioteca pessoal, com proteção dos vínculos ativos.
- [x] Cadastro e listagem de agendamento para rascunhos de reconhecimento de firma.
- [x] Reagendamento e cancelamento pelo cidadão.
- [x] Persistência SQLite/Drift das contas de Cidadãos no aplicativo nativo.
- [x] Persistência SQLite/Drift da biblioteca de Documentos no aplicativo nativo.
- [x] Persistência SQLite/Drift de Pedidos e seus vínculos com Documentos.
- [x] Persistência SQLite/Drift de Agendamentos.
- [x] Backend local FastAPI/PostgreSQL e sincronização por instalação com retorno de status dos pedidos.
- [x] Galeria e captura pela câmera demonstradas no emulador Android.
- [x] Testes automatizados de persistência e reconexão.
- [ ] OCR (previsto na proposta; complementar ao requisito nativo).
- [ ] Autenticação real e assistente de IA (complementares; não apresentar como existentes).
- [ ] Preparar apresentação prática de até 10 minutos e revisar código com estudante.

A ordem após a tarefa imediata é uma sugestão, não uma obrigação rígida: pode ser mais eficiente estabelecer a camada de persistência comum antes de replicar CRUDs, evitando retrabalho. Explique a escolha e obtenha confirmação. Antecipe testes Android para não descobrir problemas de ambiente na véspera. Não adie API/sincronização em favor de OCR/IA.

### Cadastro, login e perfil do cidadão

- O cadastro abre pelo botão Cadastre-se e pede nome, CPF fictício, telefone, e-mail e senha. Bloqueia CPF e e-mail duplicados e reserva o e-mail da conta de demonstração.
- O CidadaoCubit emite a conta da sessão e usa um repositório para ler e gravar os cadastros. Em Perfil, o cidadão vê os próprios dados e pode sair. Cadastros e pedidos permanecem no aplicativo nativo após reinício. O cidadão precisa entrar novamente.
- A edição reutiliza o formulário e permite alterar nome, telefone e e-mail. O Cubit conserva o ID, CPF, senha e perfil da conta. Ao alterar o e-mail, o novo endereço passa a ser usado no login. Os pedidos continuam vinculados ao ID do cidadão. A conta de demonstração tem dados fixos.
- Em Perfil, Excluir conta pede confirmação e verifica se existem solicitações da própria conta ainda não excluídas, incluindo rascunhos. Se puder excluir, remove o cadastro local, encerra a sessão e volta ao login. A conta de demonstração não oferece essa ação.
- `flutter test --no-pub` passou nos quatro testes. O fluxo integrado cobre cadastro, login, perfil, edição, bloqueio de e-mail reservado, rejeição do e-mail antigo, login com o novo e isolamento dos pedidos entre contas. A análise apontou cinco avisos informativos de depreciação do import de Material, sem erros.
- Após a implementação da exclusão, os quatro testes passaram novamente. O teste de conta cobre cancelamento, bloqueio com rascunho próprio, exclusão após remover o rascunho mesmo com pedido de outra conta e rejeição do login excluído. A análise apontou os mesmos cinco avisos informativos.

### Biblioteca de documentos e anexos

- Na aba Documentos, Adicionar documentos cadastra uma imagem da galeria como RG, carteira de motorista, certidão de nascimento, casamento ou óbito, boletim de ocorrência ou contrato. O DocumentoCubit registra o arquivo na biblioteca da conta. Na web, o arquivo selecionado é usado durante a sessão. Nas plataformas nativas, a cópia fica no diretório do aplicativo e o catálogo e os vínculos com pedidos ficam no SQLite.
- O formulário de pedidos oferece campos opcionais para um RG e outro documento da biblioteca. O SolicitacaoCubit valida a titularidade e o tipo dos dois arquivos. Pedidos mostra os anexos; na edição, Sem anexo remove apenas o vínculo, permitindo reutilizar a imagem em outros pedidos.
- Na biblioteca, Substituir foto mantém o ID do documento e atualiza os pedidos vinculados. Excluir documento pede confirmação e só é permitido quando nenhum pedido ativo referencia o arquivo. O teste cobre cancelamento, bloqueio por vínculo e recuperação após falha na remoção.
- Após adicionar essas ações, os cinco testes passaram, a análise apontou apenas os seis avisos informativos de Material já registrados e as compilações Android e web foram concluídas.
- Os IDs de solicitações são distintos durante a execução, inclusive para pedidos criados no mesmo microssegundo. Esse ajuste evita misturar anexos entre pedidos.
- `flutter test --no-pub` passou nos cinco testes. O teste da biblioteca cobre cadastro antes do pedido, isolamento por conta, cancelamento, seleção ao criar pelo Início e adição e remoção de vínculos ao editar.
- Após a mudança para a biblioteca, `flutter analyze --no-pub` apontou seis avisos informativos de depreciação do Material, sem erros. `flutter build apk --debug --no-pub` gerou o APK atualizado.
- `flutter build web --no-pub` gerou a versão web com sucesso.
- Na etapa anterior, o APK foi gerado após a instalação do NDK 28.2.13676358 pelo Android CLI, com o pacote `ndk/28.2.13676358`. No emulador, o seletor nativo abriu, a imagem apareceu na lista com o nome fornecido pelo sistema, e a cópia privada teve o mesmo SHA-256 da imagem original. Cancelar uma segunda seleção manteve um único anexo.

### Agendamentos de reconhecimento de firma

- A aba Pedidos oferece Agendar atendimento no menu dos rascunhos de reconhecimento de firma. O cidadão escolhe data e hora, e o cartão exibe o atendimento com status Pendente de confirmação.
- O SolicitacaoCubit valida a titularidade. O AgendamentoCubit mantém os registros em memória, recusa datas passadas e permite um único agendamento ativo por pedido. Enquanto houver agendamento ativo, o formulário mantém fixo o tipo de serviço. Ao excluir o pedido, o app avisa e remove também os agendamentos vinculados.
- Reagendar atendimento reaproveita a escolha de data e hora e mantém o ID do agendamento com status Pendente de confirmação. Cancelar agendamento pede confirmação, mantém o registro com status Cancelado e libera um novo agendamento para o mesmo pedido. O cartão mostra o registro mais recente.
- `flutter test --no-pub` passou nos sete testes. Os testes de agendamento cobrem cancelamento da escolha, restrição por tipo de serviço, cadastro e exibição, remoção junto ao pedido e rejeição de horário passado e duplicado. A análise apontou os seis avisos informativos de Material já conhecidos, sem erros.
- `flutter build apk --debug --no-pub` gerou o APK atualizado.

Após adicionar reagendamento e cancelamento, os sete testes passaram novamente. O teste integrado confirmou a atualização da data no mesmo registro, o cancelamento com confirmação e a criação de outro agendamento para o mesmo pedido. A análise manteve os seis avisos informativos de Material e o APK atualizado foi gerado.

### Persistência local de contas

- O banco nativo usa o arquivo `cartoria.sqlite` no diretório privado de suporte do aplicativo. A tabela Contas usa ID estável e restrições de unicidade para e-mail e CPF. Cadastro e edição checam duplicatas em transações.
- O repositório grava apenas o hash PBKDF2-HMAC-SHA-256 e um salt aleatório por conta. A derivação é executada fora do isolate de interface nas plataformas nativas. A senha de uma conta cadastrada fica fora do estado do Cubit e da tabela.
- O navegador mantém os dados em memória durante a sessão. O aplicativo nativo usa persistência local e pode sincronizar com a API configurada.
- `flutter test --no-pub` passou nos oito testes. O teste de integração usa um arquivo SQLite real e confirma login após reabrir, manutenção do ID, edição persistente, rejeição do e-mail antigo e exclusão persistente. A análise final apontou apenas os seis avisos informativos de Material já conhecidos.
- As compilações Android e web foram concluídas. No emulador Android, o cadastro criou `files/cartoria.sqlite`, e foi possível entrar com a mesma conta e abrir o perfil depois de encerrar o processo e relançar o aplicativo.

### Persistência local da biblioteca

- A migração da versão 1 para a 2 acrescenta a tabela Documentos ao `cartoria.sqlite`. O banco mantém as contas existentes. Cada documento tem ID estável, titular, tipo, nome, caminho da cópia privada e tipo MIME quando disponível.
- Após o login, a biblioteca carrega somente o catálogo da conta ativa. Sair limpa a lista exibida. A substituição mantém o ID, grava a referência à nova cópia e só então limpa a antiga. A exclusão mantém o bloqueio para documentos vinculados a pedidos ativos.
- O teste com SQLite real validou a migração, a reabertura por conta, a leitura das imagens, a substituição e a exclusão após reinícios e a retirada do catálogo ao excluir a conta.
- `flutter test --no-pub` passou nos nove testes. A análise manteve os seis avisos informativos de Material já conhecidos, sem erros.
- As compilações Android e web foram concluídas. No emulador Android, um RG fictício reapareceu na biblioteca após encerrar o processo e entrar novamente.

### Persistência local dos pedidos

- A migração para a versão 3 de `cartoria.sqlite` cria a tabela Pedidos e mantém contas e documentos existentes. O pedido guarda identificador estável, titular, serviço, status, datas, IDs opcionais dos anexos e sinalizadores de exclusão e sincronização.
- Após o login, o app carrega somente os pedidos da conta ativa. Cadastro, edição e exclusão só atualizam a tela após a gravação local. A exclusão lógica esconde o pedido, mantém seu registro e marca a alteração como pendente de sincronização. O SQLite impede excluir contas ou documentos ainda vinculados a pedidos ativos.
- `flutter test --no-pub` passou nos dez testes. O teste com SQLite real cobre migração, reabertura, isolamento por conta, edição e preservação dos vínculos, bloqueio de exclusões e registro da exclusão lógica.
- A análise estática reportou os seis avisos informativos de Material já conhecidos, sem erros. O APK de depuração foi compilado.

### Agendamentos persistentes e sincronização

- O esquema nativo chega à versão 5. A migração mantém os dados existentes e acrescenta agendamentos e configurações da sincronização. Data, reagendamento, cancelamento e ID do agendamento são preservados após reiniciar.
- Com `CARTORIA_API_URL` configurada, o app tenta enviar as quatro entidades após o login e a cada dez segundos. O SQLite só confirma a sincronização depois da resposta da API. O servidor usa uma revisão por instalação para rejeitar envios atrasados e fornece o status atualizado dos pedidos. Senhas e hashes de conta permanecem no aparelho.
- O backend FastAPI/PostgreSQL roda localmente pelo Docker Compose. Consulte `backend/README.md` para configuração, demonstração de reconexão e contrato HTTP. O fluxo atual preserva os dados na instalação e recebe status de pedidos. Restauração em outro aparelho e a publicação de uma API remota permanecem fora da implementação.
- Os 13 testes Flutter passaram com a API FastAPI em execução e PostgreSQL real. O teste integrado simulou falha de rede, preservou o pedido pendente, enviou após reconectar e aplicou o status remoto. O teste HTTP verificou isolamento por instalação, autoridade do servidor, rejeição de revisão antiga e exclusão lógica. A análise apresentou os seis avisos informativos de Material já conhecidos, sem erros. O APK Android de depuração foi gerado com a URL local do emulador.

### Câmera e demonstração offline-first no Android

- Em Documentos, o cidadão pode escolher Câmera ou Galeria ao cadastrar e substituir uma foto. Em Pedidos, Fotografar RG e Fotografar documento salvam a foto na biblioteca e selecionam o arquivo no formulário de criação ou edição.
- No emulador Android API 37, foram validados abertura da câmera, cadastro, cancelamento da substituição, substituição, criação do pedido com foto do RG e edição com foto do contrato. A captura usou a câmera virtual e um perfil Android temporário.
- Com a API desligada, o app informou sincronização pendente e o PostgreSQL permaneceu vazio. O pedido e as duas fotos reapareceram após encerrar o processo e entrar de novo, ainda sem API. Depois que a API voltou, o PostgreSQL recebeu automaticamente o pedido e os dois arquivos. O status Aprovado, enviado pelo servidor, apareceu no cartão do pedido no emulador.
- Os 13 testes foram validados em duas execuções. A suíte local passou com 12 testes, incluindo os dois de persistência que haviam excedido o tempo. O teste contra FastAPI e PostgreSQL reais passou na execução dedicada, junto ao teste de sincronização local. A análise estática reportou sete avisos informativos de Material, sem erros.

Última atualização em 06/12/2026, após validar a câmera e a reconexão no emulador Android.
