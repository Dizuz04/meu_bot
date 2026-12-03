# MeuBot

MeuBot é um bot simples para Discord escrito em Elixir. Ao receber o comando `!conselho`, ele busca um conselho aleatório em inglês, traduz o texto para português e envia a resposta em um canal do Discord.

## Funcionalidades

- Conexão com o Discord usando o Nostrum.
- Comando `!conselho` em mensagens do servidor.
- Busca de conselhos na API Advice Slip.
- Tradução para português pela MyMemory.

## Pré-requisitos

Para executar o projeto, instale:

- [Git](https://git-scm.com/downloads)
- [Elixir](https://elixir-lang.org/install.html) e Erlang/OTP
- Uma conta no [Discord](https://discord.com/)
- Uma aplicação/bot criada no [Discord Developer Portal](https://discord.com/developers/applications)

Este projeto foi desenvolvido com Elixir 1.20 e OTP 29.

## Configuração do bot no Discord

1. Acesse o Discord Developer Portal e crie uma aplicação.
2. Na seção **Bot**, crie o bot e copie o token.
3. Ative a opção **Message Content Intent** na seção **Privileged Gateway Intents**.
4. Em **OAuth2 > URL Generator**, selecione o scope `bot` e as permissões necessárias:
   - Ler mensagens
   - Ler histórico de mensagens
   - Enviar mensagens
5. Abra a URL gerada e adicione o bot ao servidor.

> Nunca compartilhe ou envie o token do bot para o GitHub. O token é carregado pela variável de ambiente `DISCORD_TOKEN`.

## Instalação em outra máquina

### Windows (PowerShell)

```powershell
git clone https://github.com/SEU_USUARIO/meu_bot.git
cd meu_bot
$env:DISCORD_TOKEN="SEU_TOKEN_AQUI"
mix deps.get
mix run --no-halt
```

### Linux/macOS

```bash
git clone https://github.com/SEU_USUARIO/meu_bot.git
cd meu_bot
export DISCORD_TOKEN="SEU_TOKEN_AQUI"
mix deps.get
mix run --no-halt
```

O terminal precisa permanecer aberto enquanto o bot estiver em execução.

## Uso

No canal do Discord em que o bot possui acesso, envie:

```text
!conselho
```

O bot buscará e enviará um conselho traduzido para português.

## Execução dos testes

```powershell
mix test
```

## Estrutura principal

```text
lib/
├── meu_bot.ex              # Módulo principal
└── meu_bot/
    ├── application.ex      # Inicialização da aplicação
    ├── commands.ex         # Busca e tradução do conselho
    └── consumer.ex         # Processamento dos eventos do Discord
config/
└── runtime.exs             # Configuração do token via variável de ambiente
```

## Dependências

- [Nostrum](https://hexdocs.pm/nostrum/) — cliente do Discord para Elixir.
- [HTTPoison](https://hexdocs.pm/httppoison/) — chamadas HTTP.
- [Jason](https://hexdocs.pm/jason/) — leitura e escrita de JSON.

## Segurança

Não adicione tokens, senhas ou arquivos `.env` ao repositório. Se um token tiver sido publicado anteriormente, redefina-o no Discord Developer Portal.

