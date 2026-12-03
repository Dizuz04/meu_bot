defmodule MeuBot.Commands do
  @moduledoc """
  Implementação dos comandos do bot.
  """

  # Comando sem parâmetro: busca o conselho (Advice Slip) e traduz (MyMemory).
  def conselho do
    "https://api.adviceslip.com/advice"
    |> HTTPoison.get()
    |> tratar_conselho()
    |> case do
      {:ok, ingles} -> traduzir(ingles)
      {:error, mensagem} -> mensagem
    end
  end

  defp tratar_conselho({:ok, %{status_code: 200, body: body}}) do
    case Jason.decode(body) do
      {:ok, %{"slip" => %{"advice" => conselho}}} -> {:ok, conselho}
      _ -> {:error, "Não consegui interpretar o conselho."}
    end
  end

  defp tratar_conselho(_erro), do: {:error, "Não consegui buscar um conselho agora."}

  defp traduzir(texto) do
    "https://api.mymemory.translated.net/get?q=#{URI.encode_www_form(texto)}&langpair=en|pt"
    |> HTTPoison.get()
    |> tratar_traducao(texto)
  end

  defp tratar_traducao({:ok, %{status_code: 200, body: body}}, original) do
    case Jason.decode(body) do
      {:ok, %{"responseData" => %{"translatedText" => traduzido}}} -> traduzido
      _ -> original
    end
  end

  defp tratar_traducao(_erro, original), do: original
end