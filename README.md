# Gestop

O GestTop é uma aplicação mobile desenvolvida para centralizar o acesso dos motoristas aos serviços oferecidos pela plataforma de gestão administrativa e documental da empresa. O aplicativo tem como objetivo simplificar a consulta de informações e documentos, reduzindo a necessidade de acesso ao sistema web e proporcionando uma experiência mais prática e acessível em dispositivos móveis.
<br><br>
A aplicação permite que o motorista realize autenticação segura, mantenha sua sessão ativa sem necessidade de login recorrente, receba notificações em tempo real, consulte documentos disponibilizados pela empresa e realize o envio de arquivos quando necessário. Entre as principais funcionalidades do sistema estão:

- Autenticação de usuários com persistência de sessão;
- Recuperação de senha (opcional);
- _Logout_ com invalidação do token de acesso;
- Recebimento de notificações _push_ por meio do _OneSignal_;
- Consulta e visualização de documentos em PDF;
- Consulta de informações cadastrais e demais dados disponibilizados pela empresa;
- Envio de documentos pelo motorista, incluindo arquivos PDF e imagens.

Este repositório representa o lado servidor deste projeto, usando o framework Flutter.

## Inicialização

Primeiramente, instale todas as configurações do flutter em sua máquina, caso já não esteja instalada. Siga a documentação: https://docs.flutter.dev/get-started/install

Após isso, copie o arquivo .env.example e cole na raiz do repositório.

Em seguida, renomei o arquivo para .env e adicione a baseURL do backend entre as aspas do BASE_URL="...".

Após essa configuração, volte ao projeto e execute os seguintes comandos no terminal:

- flutter clean
- flutter pub get
- dart run flutter_launcher_icons
- dart run flutter_native_splash:create
- dart run build_runner build
- cd uikit/
- flutter clean
- flutter pub get
- cd ..

Conecte o usb do seu disposito _android_ no computador e escolha o dispositivo, através deste comando:

- flutter devices

Rode o aplicativo, através deste comando:

- flutter run -d nome_do_dispositivo --verbose

## Dependências

Todas as dependências utilizadas pelo projeto encontram-se declaradas no arquivo:

_[pubspec.yaml](pubspec.yaml)_

Sempre que uma nova dependência for adicionada ou atualizada, execute o comando:

_flutter pub get_

para que o Flutter realize o download e configure os pacotes necessários.

## Arqutetura

O projeto foi desenvolvido utilizando a arquitetura **MVVM** (*Model-View-ViewModel*) em conjunto com uma abordagem **modular** por funcionalidades (*Feature Modules*). Essa estrutura tem como objetivo promover:

- Baixo acoplamento entre módulos;
- Alta coesão entre responsabilidades;
- Facilidade de manutenção;
- Escalabilidade para futuras funcionalidades;
- Melhor testabilidade dos componentes da aplicação.

Cada funcionalidade da aplicação é organizada de forma independente dentro do diretório _features/_, contendo suas próprias camadas de dados, domínio e apresentação. Além disso, recursos compartilhados entre módulos, como serviços, _interceptadores_, componentes visuais reutilizáveis, validações e utilitários, são centralizados no diretório _core/_.

## Organização do Projeto

O projeto está organizado em quatro diretórios principais:

```text
assets/
lib/
test/
uikit/
```

Cada uma possui uma responsabilidade específica dentro da aplicação.

### Assets

O diretório _assets/_ é responsável por armazenar arquivos estáticos utilizados pela aplicação. Esses recursos podem ser consumidos por qualquer módulo do projeto e normalmente incluem imagens, ícones e fontes customizadas. Veja abaixo como o diretório está organizado:

```text
assets/
├── font/
├── icons/
└── images/
```

**_font/:_** armazena famílias de fontes utilizadas pela aplicação.<br>
**_icons/:_** contém ícones personalizados em formatos como SVG ou PNG.<br>
**_images/:_** contém imagens, logos, banners, ilustrações e demais recursos visuais.

### Lib

O diretório _lib/_ contém todo o código-fonte da aplicação. É nele que estão localizadas as regras de negócio, gerenciamento de estado, navegação, comunicação com _APIs_ e interface do usuário. Veja abaixo como o diretório está organizado:

```text
lib/
├── app/
│   ├── core/
│   │   ├── errors/
│   │   ├── exceptions/
│   │   ├── interceptors/
│   │   ├── services/
│   │   ├── widgets/
│   │   ├── controllers/
│   │   ├── value_objects/
│   │   └── utils/
│   ├── features/
│   │   ├── module_exemple/
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   ├── repositories/
│   │   │   │   └── mappers/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   ├── repositories/
│   │   │   │   └── params/
│   │   │   ├── presentation/
│   │   │   │   ├── viewmodels/
│   │   │   │   ├── controllers/
│   │   │   │   ├── pages/
│   │   │   │   └── widgets/
│   │   └── └── module_exemple.dart
│   ├── app_bindings.dart
│   ├── app_routes.dart
│   └── app_widget.dart
└── main.dart
```

#### app/

Contém toda a estrutura arquitetural da aplicação.

#### Core

O diretório _core/_ contém recursos compartilhados por toda a aplicação. Tudo que não pertence a uma funcionalidade específica deve ser armazenado aqui.

**_errors/:_** definições de erros de negócio.<br>
**_exceptions/:_** exceções lançadas durante a execução da aplicação.<br>
**_interceptors/:_** interceptadores utilizados em requisições _HTTP_.<br>
**_services/:_** serviços compartilhados por toda a aplicação.<br>
**_widgets/:_ _widgets_** reutilizáveis globalmente.<br>
**_controllers/:_** controladores globais da aplicação.<br>
***value_objects/:*** objetos de valor reutilizáveis e responsáveis por validações.<br>
**_utils/:_** funções utilitárias e helpers.

#### Features

O diretório _features/_ contém os módulos da aplicação. Cada módulo representa uma funcionalidade independente e deve ser o mais autocontido possível.

**_data/:_** camada responsável pela manipulação e persistência dos dados. Nela contém:
- _models/:_ modelos utilizados para representar dados.
- _repositories/:_ implementações concretas dos repositórios.
- _mappers:_ responsáveis pela conversão entre objetos vindo de parâmetros.

**_domain/:_** camada responsável pelos contratos e objetos utilizados pelas regras de negócio.
- _entities/:_ contém os objetos centrais do domínio da aplicação.
- _repositories/:_ interfaces dos repositórios.
- _params/:_ objetos utilizados para entrada de dados e parâmetros de operações.

**_presentation/:_** camada responsável pela a apresentação da funcionalidade.
- _viewmodels/:_ responsáveis por orquestrar operações e interagir com a camada de dados.
- _controllers/:_ responsáveis pelo gerenciamento de estado da funcionalidade.
- _pages/:_ telas da funcionalidade.
- _widgets/:_ componentes visuais específicos do módulo

***module_example.dart:*** arquivo responsável por centralizar configurações específicas do módulo, como exports, bindings, caminhos ou definições internas.

#### app_bindings.dart

Centraliza o registro de dependências da aplicação.

#### app_routes.dart

Centraliza as rotas da aplicação.

#### app_widget.dart

_Widget_ raiz da aplicação, responsável por configurar temas, rotas e demais configurações globais.

#### main

Ponto de entrada da aplicação.

### Test

O diretório _test/_ contém todos os testes automatizados do projeto. Sua estrutura deve seguir, sempre que possível, a mesma organização utilizada dentro do diretório _lib/_. Veja abaixo como o diretório está organizado, explicitamente a implementação de testes unitários:

```text
test/
├── app/
│   ├── core/
│   │   └── value_object/
│   ├── features/
│   │   ├── module_exemple
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   ├── mappers/
│   │   │   │   └── repositories/
│   │   │   ├── presentation/
└── └── └── └── └── viewmodels/
```

A principal regra adotada é: <br>

_Todo componente relevante da aplicação deve possuir um teste correspondente, mantendo a mesma estrutura de diretórios sempre que possível._ <br>

Dessa forma, a localização dos testes se torna previsível e alinhada com a estrutura do código-fonte.

### UIKit

O diretório _uikit/_ representa o _Design System_ da aplicação. Seu objetivo é centralizar componentes visuais, identidade visual e tokens de design, garantindo consistência visual em todo o projeto. Veja abaixo como o diretório está organizado:

```text
uikit/
├── lib/
│   ├── atomic/
│   │   ├── atoms/
│   │   ├── molecules/
│   │   ├── organisms/
│   │   └── atomic.dart
│   ├── tokens/
│   │   ├── colors/
│   │   ├── icon/
│   │   ├── regex/
│   │   ├── sizes/
│   │   ├── typography/
│   │   └── token.dart
│   ├── visual_identity/
│   │   ├── schemes/
│   │   ├── themes/
│   ├── └── visual_identity.dart
└── └── uikit.dart
```

#### atomic/

Implementa os conceitos de Atomic Design.

**_atoms/:_** componentes básicos da interface, como botões, textos e ícones.<br>
**_molecules/:_** composição de múltiplos atoms.<br>
**_organisms/:_** componentes maiores e mais complexos formados por molecules e atoms.<br>
**_atomic.dart:_** exporta os componentes da camada Atomic.

#### tokens/

Centraliza valores reutilizáveis do Design System.

**_colors/:_** paleta de cores da aplicação.<br>
**_icon/:_** definições e referências de ícones.<br>
**_regex/:_** expressões regulares compartilhadas.<br>
**_sizes/:_** espaçamentos, margens e dimensões padronizadas.<br>
**_typography/:_** definições tipográficas.<br>
**_token.dart:_** exportação central dos tokens.

#### visual_identity/

Responsável pela identidade visual da aplicação.

**_schemes/:_** esquemas de cores.<br>
**_themes/:_** temas da aplicação.<br>
***visual_identity.dart:*** exportação central da identidade visual.<br>

#### uikit.dart

Arquivo responsável por exportar toda a biblioteca UIKit.

## Controle de Mudanças de Código

O controle de mudanças é um processo estruturado para gerenciar modificações no código-fonte de um projeto, garantindo estabilidade, rastreabilidade e qualidade. Ele define como as alterações são desenvolvidas, testadas e promovidas até a produção, minimizando riscos e falhas. Dessa forma, utilizamos Git como sistema de controle de versão distribuído e GitHub como plataforma para gerenciamento de repositórios, revisão de código e colaboração entre desenvolvedores.

### Fluxo de linhas:

- **Branches de Funcionalidades**:
    - Linhas responsáveis pelo de desenvolvimento, criada a partir da branch "dev";
    - A _branch_ deve começar com o prefixo "feat/", depois o nome da funcionalidade que será tratada. Exemplo: _feat/auth_;
    - Após a implementação, deve-se abrir um _Pull Request_ para a branch "dev";
    
- **Homologação**:
    - Linha chamada "dev" responsável por validar as branches criadas antes de ser envida para a produção;
    - Linha criada a partir da branch "main";
    - Caso todas as branches criadas sejam validadas com sucesso nesta linha, haverá um _Pull Request_ para a linha de produção (_main_);
    - Caso exista algum erro ao realizar a validação de alguma _branch_ enviada para essa linha, deverá ser criada branches de correção (_hotfix_) até que tudo esteja validado com sucesso.

- **Produção**:
    - Linha responsável por receber códigos validados pela _branch_ de homologação (_dev_) e por subir o sistema para o servidor de produção automaticamente, quando houver um ambiete preparado;
    - Se trata da linha chamada "main";
    - Caso exista algum erro no sistema em produção, será feita a restauração do "commit" anterior, caso exista versões antigas, e deverá ser criadas branches de correção (_hotfix_).
    
- **Branches das correções de erro:**
    - Linha responsável pela correção de erros verificada na branch de homologação ou produção;
    - A branch deve começar com o prefixo "hotfix/", depois o nome da funcionalidade que será tratada. Exemplo: _hotfix/fix-login-authorization_;
    - Se um erro for identificado nas validações da linha "dev" ou na "main", uma nova branch de hotfix será criada a partir dela;
    - Cada correção será implementada, testada e, se aprovada, integrada novamente à _dev_, assim como nas branches de funcionalidade.

### Diagrama de Fluxo:

O fluxo ilustrado abaixo demonstrando as linhas de desenvolvimento (branches das funcionalidades, representadas por "feat"), homologação ("dev"), produção ("main") e correções ("hotfix"). Esse diagrama reforça a importância de seguir o processo para garantir a qualidade e integridade do código.

[![Fluxo de Mudanças](https://i.postimg.cc/26zB50dN/Fluxo-de-mudan-as-2.png)](https://postimg.cc/CZQKPH6c)






