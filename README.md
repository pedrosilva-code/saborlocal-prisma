# Sabor Local

Aplicativo para consultar um cardápio de culinária mineira e fazer pedidos. Desenvolvido pelo **grupo Prisma** como projeto acadêmico da **Faculdade Impacta**, o Sabor Local reúne em uma única jornada o cadastro do cliente, a escolha dos produtos, o pagamento por cartão e a consulta de pedidos.

Esta exportação do FlutterFlow contém o código Flutter do aplicativo do cliente, na versão `1.0.12+12`. O projeto também tem documentação de um painel administrativo para gestão de papéis, colaboradores e produtos. O painel fica fora desta exportação.

## Telas do aplicativo

Protótipos da jornada de compra, com conteúdo ilustrativo. Selecione uma imagem para abrir a tela em tamanho original.

| Cardápio | Detalhe do prato | Carrinho | Pagamento | Histórico |
| :---: | :---: | :---: | :---: | :---: |
| <a href="docs/telas/cardapio.png"><img src="docs/telas/cardapio.png" alt="Cardápio com busca e filtros por categoria" width="92"></a> | <a href="docs/telas/detalhe-do-prato.png"><img src="docs/telas/detalhe-do-prato.png" alt="Detalhe do tutu à mineira com descrição e campo de observações" width="137"></a> | <a href="docs/telas/carrinho.png"><img src="docs/telas/carrinho.png" alt="Carrinho com seletor de quantidade e resumo do pedido" width="137"></a> | <a href="docs/telas/pagamento.png"><img src="docs/telas/pagamento.png" alt="Pagamento sem cartão cadastrado, com opção de adicionar um cartão" width="137"></a> | <a href="docs/telas/historico.png"><img src="docs/telas/historico.png" alt="Histórico com exemplo de pedido em andamento" width="137"></a> |

## Funcionalidades

| Área | Implementação no aplicativo |
| --- | --- |
| Conta | Cadastro, validação por código enviado por e-mail, reenvio do código, login e saída da conta. |
| Cardápio | Listagem, busca de produtos e filtro por categoria. A tela de detalhes permite escolher a quantidade e informar uma observação. |
| Carrinho e pedidos | Ajuste de quantidades, remoção de itens e cálculo de subtotal e total. O app cria o pedido pela API antes de abrir a tela de pagamento. |
| Pagamento | Cadastro, listagem, seleção e exclusão de cartões no fluxo de compra. Identificação da bandeira no app e consulta de BIN para preencher o banco quando o serviço retorna essa informação. A solicitação de pagamento vincula o pedido ao cartão selecionado. |
| Histórico | Listagem dos pedidos do cliente com itens e status, além de busca por número. |
| Perfil e atendimento | Consulta de dados do cliente, gerenciamento de endereços com preenchimento por CEP, perguntas frequentes e chat com assistente no cardápio. |

## Arquitetura e decisões técnicas

- **FlutterFlow, Flutter e Dart.** As telas e seus modelos estão organizados em [`lib/pages/`](lib/pages/). O app usa GoRouter para navegação e Provider para disponibilizar o estado compartilhado.
- **APIs REST no Xano.** [`api_calls.dart`](lib/backend/api_requests/api_calls.dart) reúne as chamadas e o mapeamento de respostas. O [`api_manager.dart`](lib/backend/api_requests/api_manager.dart) executa as requisições HTTP. As operações autenticadas usam o token recebido no login, enviado como Bearer nas chamadas protegidas.
- **Estado e funções em Dart.** [`FFAppState`](lib/app_state.dart) mantém os dados compartilhados entre telas. O token e alguns dados do perfil são persistidos via SharedPreferences. Os [tipos de dados](lib/backend/schema/structs/) representam itens do carrinho, pedidos, cartões e mensagens. As [funções do app](lib/custom_functions/) incluem formatação de moeda, validação de CPF e preparação dos itens para a API.
- **Integrações externas.** O app consulta o ViaCEP para preencher endereços e o Binlist para identificar o banco pelo BIN do cartão. O chat envia mensagens a uma API do Xano e exibe a resposta. Os materiais do projeto incluem um workflow de teste em n8n, que fica fora desta exportação. A integração entre o Xano e esse workflow requer verificação no ambiente de implantação.

No checkout, o app transforma os itens do carrinho no formato da API, cria o pedido e repassa o ID retornado à tela de pagamento. Essa tela consulta o pedido e os cartões da conta, solicita o pagamento e encaminha o cliente ao histórico quando a API responde com sucesso.

## Como executar

### Pré-requisitos

- Flutter SDK no canal estável com Dart compatível com as dependências do [`pubspec.yaml`](pubspec.yaml). A faixa declarada no projeto é `>=3.0.0 <4.0.0`. A resolução das dependências pode exigir uma versão mais recente dentro dessa faixa.
- Git e acesso à internet para baixar dependências, incluindo pacotes referenciados diretamente em um repositório Git.
- Um ambiente de teste autorizado do Xano com as rotas e formatos de resposta esperados pelo aplicativo. O fluxo completo depende também do envio de e-mail para validação de conta.
- Chrome para execução web. No Android, use JDK 17, Android SDK 36, NDK `28.2.13676358` e um emulador ou aparelho com API 24 ou superior. A configuração do ZIP aponta para o Gradle 8.14. [Compatibilidade do Android Gradle Plugin 8.11](https://developer.android.com/build/releases/agp-8-11-0-release-notes)

### Configuração e comandos

1. Descompacte o ZIP e abra um terminal na pasta que contém `pubspec.yaml`.
2. Revise as URLs em [`lib/backend/api_requests/api_calls.dart`](lib/backend/api_requests/api_calls.dart) e aponte as chamadas do Xano para o ambiente de teste. O export usa URLs definidas no código. Preserve os métodos, parâmetros e formatos de resposta declarados nas chamadas. Use uma conta e dados fictícios de teste.
3. Verifique o ambiente e baixe os pacotes.

   ```bash
   flutter doctor -v
   flutter pub get
   ```

4. Abra a versão web ou selecione um dispositivo Android.

   ```bash
   flutter run -d chrome
   ```

   Para Android, abra o emulador ou conecte o aparelho. Rode `flutter devices` e depois `flutter run -d <id-do-dispositivo>`. O ZIP vem sem os scripts e o JAR do Gradle Wrapper. O Flutter preenche os arquivos ausentes na compilação e preserva as configurações existentes em [`android/`](android/). [Implementação do Gradle Wrapper no Flutter](https://github.com/flutter/flutter/blob/master/packages/flutter_tools/lib/src/android/gradle_utils.dart)

O ZIP inclui configurações de iOS. Para essa plataforma, o projeto define iOS 15.0 no [`Podfile`](ios/Podfile) e exige macOS, Xcode e CocoaPods. A execução nos dispositivos e a comunicação com os serviços externos ainda precisam ser validadas no ambiente de teste. No navegador, as APIs precisam aceitar requisições da origem do app via CORS.

## Escopo e limitações

- **Backend e administração.** O ZIP traz o cliente HTTP. A configuração do Xano, o banco de dados, os fluxos de automação e as telas administrativas ficam fora do código exportado.
- **Pagamento.** O app envia dados do cartão à API no cadastro e usa a referência retornada no checkout. O código do cliente permite verificar o envio da solicitação e o tratamento da resposta HTTP. O processamento financeiro, o gateway e a tokenização dependem do backend e ainda precisam de validação. Use exclusivamente dados fictícios em demonstrações.
- **Sessão e dados locais.** O app grava o token e dados do perfil em preferências locais. Para uso em produção, a sessão precisa de armazenamento seguro e as chamadas autenticadas precisam manter o token fora dos parâmetros de URL. Mantenha chaves e segredos no servidor.
- **Carrinho e testes.** O carrinho usado na compra fica em memória e pode ser perdido ao reiniciar o app. O [teste incluído](test/widget_test.dart) verifica somente a configuração básica do ambiente de testes. Os fluxos de compra exigem validação com o backend.

## Contexto acadêmico e equipe

O projeto reuniu design de interface, modelagem conceitual de dados e integração com APIs. O modelo conceitual descreve as relações entre clientes, endereços, produtos e pedidos, presentes nas telas e nas chamadas da jornada de compra.

**Integrantes do Prisma**

- Pedro Alexander
- Riquelme Viana
- Guilherme Gonçalves
- Caio Moura
- Ebenezer Marcelo
