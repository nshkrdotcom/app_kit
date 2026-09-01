if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AppKitMezzanineBridge.MixProject do
  use Mix.Project

  def project do
    [
      app: :app_kit_mezzanine_bridge,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      dialyzer: dialyzer(),
      description: "Internal AppKit bridge over lower-backed Mezzanine service modules",
      docs: [main: "readme", extras: ["README.md"]],
      name: "AppKit Mezzanine Bridge"
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {AppKit.Bridges.MezzanineBridge.Application, []}
    ]
  end

  def cli do
    [preferred_envs: [test: :test, ci: :test]]
  end

  defp dialyzer do
    [plt_add_deps: :apps_tree, plt_core_path: Path.expand("_build/dialyzer_core", __DIR__)]
  end

  defp aliases do
    [
      test: ["ash.setup --quiet", "leasing.migrate", "test"],
      "leasing.migrate": [
        "ecto.migrate -r Mezzanine.Execution.Repo --migrations-path ../../../mezzanine/core/leasing/priv/repo/migrations"
      ],
      ci: [
        "format --check-formatted",
        "compile --warnings-as-errors",
        "cmd env MIX_ENV=test mix test",
        "credo --strict",
        "cmd env MIX_ENV=dev mix dialyzer --force-check",
        "cmd env MIX_ENV=dev mix docs --warnings-as-errors"
      ]
    ]
  end

  defp deps do
    [
      {:app_kit_core, path: "../../core/app_kit_core"},
      {:app_kit_run_governance, path: "../../core/run_governance"},
      execution_plane_dep(),
      workspace_dep({:ground_plane_contracts, "~> 0.1.0", override: true}),
      workspace_dep({:ground_plane_persistence_policy, "~> 0.1.0", override: true}),
      workspace_dep({:pristine, "~> 0.2.1", override: true}),
      workspace_dep({:jido_integration_contracts, "~> 0.1.0", override: true}),
      workspace_dep({:mezzanine_audit_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_execution_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_leasing, "~> 0.1.0"}),
      workspace_dep({:mezzanine_m1_m2_runtime, "~> 0.1.0"}),
      workspace_dep({:mezzanine_workflow_runtime, "~> 0.1.0"}),
      workspace_dep({:mezzanine_operator_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_projection_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_source_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_decision_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_governed_effects, "~> 0.1.0"}),
      workspace_dep({:mezzanine_evidence_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_archival_engine, "~> 0.1.0"}),
      workspace_dep({:mezzanine_config_registry, "~> 0.1.0"}),
      workspace_dep({:mezzanine_pack_model, "~> 0.1.0"}),
      workspace_dep({:mezzanine_pack_compiler, "~> 0.1.0"}),
      workspace_dep({:mezzanine_core, "~> 0.1.0"}),
      workspace_dep({:mezzanine_integration_bridge, "~> 0.1.0"}),
      workspace_dep({:citadel_authority_contract, "~> 0.1.0", runtime: false, override: true}),
      workspace_dep(
        {:jido_integration_v2_direct_runtime, "~> 0.1.0",
         only: :test, runtime: false, override: true}
      ),
      workspace_dep({:aitrace, "~> 0.1.0", only: :test, runtime: false, override: true}),
      {:ash, "~> 3.24"},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.40.1", only: :dev, runtime: false}
    ]
  end

  defp execution_plane_dep do
    workspace_dep({:execution_plane, "~> 0.2.0", override: true})
  end

  defp workspace_dep(committed) do
    if function_exported?(MixWorkspaceOpsBootstrap, :dep, 2),
      do: apply(MixWorkspaceOpsBootstrap, :dep, [committed, __DIR__]),
      else: committed
  end
end
