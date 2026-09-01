Code.require_file("workspace_contract.exs", __DIR__)

defmodule AppKit.Build.WeldContract do
  @moduledoc false

  alias AppKit.Build.WorkspaceContract

  @dependencies [
    jido_integration_contracts: [
      opts: [
        github: "nshkrdotcom/jido_integration",
        branch: "main",
        subdir: "core/contracts",
        runtime: false,
        override: true
      ]
    ],
    jido_integration_v2_tool_contracts: [
      opts: [
        github: "nshkrdotcom/jido_integration",
        branch: "main",
        subdir: "core/tool_contracts",
        runtime: false,
        override: true
      ]
    ],
    jido_hive_agent_coordinator: [
      opts: [
        github: "nshkrdotcom/jido_hive",
        branch: "main",
        subdir: "core/agent_coordinator",
        runtime: false,
        override: true
      ]
    ],
    jido_hive_inter_agent_messaging: [
      opts: [
        github: "nshkrdotcom/jido_hive",
        branch: "main",
        subdir: "core/inter_agent_messaging",
        runtime: false,
        override: true
      ]
    ],
    jido_hive_shared_memory_facade: [
      opts: [
        github: "nshkrdotcom/jido_hive",
        branch: "main",
        subdir: "core/shared_memory_facade",
        runtime: false,
        override: true
      ]
    ],
    jido_hive_coordination_patterns: [
      opts: [
        github: "nshkrdotcom/jido_hive",
        branch: "main",
        subdir: "core/coordination_patterns",
        runtime: false,
        override: true
      ]
    ],
    mezzanine_headless_coding_ops: [
      opts: [
        github: "nshkrdotcom/mezzanine",
        branch: "main",
        subdir: "core/headless_coding_ops",
        runtime: false,
        override: true
      ]
    ],
    outer_brain_memory_contracts: [
      opts: [
        github: "nshkrdotcom/outer_brain",
        branch: "main",
        subdir: "core/memory_contracts"
      ]
    ],
    outer_brain_prompt_fabric: [
      opts: [
        github: "nshkrdotcom/outer_brain",
        branch: "main",
        subdir: "core/prompt_fabric"
      ]
    ],
    outer_brain_context_abi: [
      opts: [
        github: "nshkrdotcom/outer_brain",
        branch: "main",
        subdir: "core/context_abi"
      ]
    ],
    outer_brain_guardrail_contracts: [
      opts: [
        github: "nshkrdotcom/outer_brain",
        branch: "main",
        subdir: "core/guardrail_contracts"
      ]
    ],
    ai_trace_replay_contracts: [
      opts: [
        github: "nshkrdotcom/AITrace",
        branch: "main",
        subdir: "core/replay_contracts"
      ]
    ]
  ]

  @artifact_docs [
    "README.md",
    "docs/overview.md",
    "docs/layout.md",
    "docs/surfaces.md",
    "docs/composition.md"
  ]

  def manifest do
    [
      workspace: [
        root: "..",
        project_globs: WorkspaceContract.active_project_globs()
      ],
      classify: [
        tooling: ["."],
        proofs: ["examples/reference_host"]
      ],
      publication: [
        internal_only: [
          ".",
          "core/memory_surface",
          "core/context_budget_surface",
          "core/prompt_surface",
          "core/context_surface",
          "core/guardrail_surface",
          "core/eval_surface",
          "core/replay_surface",
          "core/cost_surface",
          "core/budget_surface",
          "core/model_surface",
          "core/optimization_surface",
          "core/coordination_surface",
          "core/adaptive_control_surface",
          "core/skill_surface",
          "core/hive_surface",
          "web/components",
          "web/operator_console",
          "web/replay_viewer",
          "web/policy_authoring",
          "web/cost_dashboard",
          "web/eval_studio",
          "examples/reference_host"
        ]
      ],
      dependencies: @dependencies,
      artifacts: [
        app_kit_core: artifact()
      ]
    ]
  end

  def artifact do
    [
      roots: ["core/app_kit_core", "core/authority_projections", "core/headless_surface"],
      package: [
        name: "app_kit_core",
        otp_app: :app_kit_core,
        version: "0.1.0",
        description: "Projected northbound surface-core package from the AppKit workspace"
      ],
      output: [
        docs: @artifact_docs,
        assets: ["CHANGELOG.md", "LICENSE"]
      ],
      verify: [
        artifact_tests: ["packaging/weld/app_kit_core/test"],
        hex_build: false,
        hex_publish: false
      ]
    ]
  end
end

AppKit.Build.WeldContract.manifest()
