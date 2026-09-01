if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AppKitHeadlessSurface.MixProject do
  use Mix.Project

  def project do
    [
      app: :app_kit_headless_surface,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      dialyzer: [plt_add_deps: :apps_tree],
      description: "HTTP-safe headless surface contracts over governed coding ops",
      docs: [main: "readme", extras: ["README.md"]],
      name: "AppKit Headless Surface"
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
      {:app_kit_core, path: "../app_kit_core"},
      {:app_kit_scope_objects, path: "../scope_objects", runtime: false},
      {:app_kit_run_governance, path: "../run_governance", runtime: false},
      {:app_kit_runtime_gateway, path: "../runtime_gateway", runtime: false},
      {:app_kit_authority_projections, path: "../authority_projections", runtime: false},
      workspace_dep({:mezzanine_headless_coding_ops, "~> 0.1.0", runtime: false}),
      workspace_dep({:jido_integration_contracts, "~> 0.1.0", override: true, runtime: false}),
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
