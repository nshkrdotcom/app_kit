if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AppKitOuterBrainBridge.MixProject do
  use Mix.Project

  def project do
    [
      app: :app_kit_outer_brain_bridge,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "App-facing bridge over the outer_brain seam",
      docs: [main: "readme", extras: ["README.md"]],
      name: "AppKit Outer Brain Bridge"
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
      {:app_kit_core, path: "../../core/app_kit_core"},
      {:app_kit_memory_surface, path: "../../core/memory_surface"},
      {:app_kit_scope_objects, path: "../../core/scope_objects"},
      workspace_dep({:outer_brain_contracts, "~> 0.1.0"}),
      workspace_dep({:outer_brain_domain_bridge, "~> 0.1.0"}),
      workspace_dep({:outer_brain_prompting, "~> 0.1.0"}),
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
