if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AppKitReferenceHost.MixProject do
  use Mix.Project

  def project do
    [
      app: :app_kit_reference_host,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "Reference host proving the AppKit northbound composition path",
      docs: [main: "readme", extras: ["README.md"]],
      name: "AppKit Reference Host"
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  def cli do
    [preferred_envs: [ci: :test]]
  end

  defp deps do
    [
      {:app_kit_chat_surface, path: "../../core/chat_surface"},
      {:app_kit_domain_surface, path: "../../core/domain_surface"},
      {:app_kit_operator_surface, path: "../../core/operator_surface"},
      {:app_kit_runtime_gateway, path: "../../core/runtime_gateway"},
      {:app_kit_scope_objects, path: "../../core/scope_objects"},
      {:app_kit_core, path: "../../core/app_kit_core"},
      workspace_dep({:citadel_domain_surface, "~> 0.1.0"}),
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.40.1", only: :dev, runtime: false}
    ]
  end

  defp workspace_dep(committed) do
    if function_exported?(MixWorkspaceOpsBootstrap, :dep, 2),
      do: apply(MixWorkspaceOpsBootstrap, :dep, [committed, __DIR__]),
      else: committed
  end
end
