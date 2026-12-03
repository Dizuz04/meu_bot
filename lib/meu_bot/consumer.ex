defmodule MeuBot.Consumer do
  use Nostrum.Consumer

  def handle_event({:MESSAGE_CREATE, msg, _ws_state}) do
    handle_message(msg)
  end

  # Ignora mensagens de bots (inclusive do próprio bot).
  defp handle_message(%{author: %{bot: true}}), do: :ignore

  defp handle_message(%{content: "!conselho"} = msg) do
    enviar(msg, MeuBot.Commands.conselho())
  end

  defp handle_message(_msg), do: :ignore

  defp enviar(msg, texto) do
    Nostrum.Api.Message.create(msg.channel_id, texto)
  end
end