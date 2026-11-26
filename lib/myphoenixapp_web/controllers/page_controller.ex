defmodule MyphoenixappWeb.PageController do
  use MyphoenixappWeb, :controller

  def home(conn, _params) do
    # The home page is often custom made,
    # so skip the default app layout.
    version = Application.spec(:myphoenixapp, :vsn) |> to_string()
    render(conn, :home, layout: false, version: version)
  end
end
