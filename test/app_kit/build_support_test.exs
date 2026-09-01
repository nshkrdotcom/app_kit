defmodule AppKit.BuildSupportTest do
  use ExUnit.Case, async: true

  @repo_root Path.expand("../..", __DIR__)

  test "package persistence and no-bypass README text is anchored to the common source" do
    common =
      @repo_root
      |> Path.join("docs/common_persistence_no_bypass.md")
      |> File.read!()
      |> String.trim()

    for package_root <- persistence_doc_package_roots() do
      readme = package_root |> Path.join("README.md") |> File.read!()

      assert String.contains?(readme, common),
             "#{Path.relative_to(package_root, @repo_root)} README drifted from common persistence/no-bypass text"
    end
  end

  defp persistence_doc_package_roots do
    [
      @repo_root,
      Path.join(@repo_root, "bridges/mezzanine_bridge"),
      Path.join(@repo_root, "bridges/outer_brain_bridge"),
      Path.join(@repo_root, "bridges/projection_bridge"),
      Path.join(@repo_root, "core/app_kit_core"),
      Path.join(@repo_root, "core/authority_projections"),
      Path.join(@repo_root, "core/headless_surface"),
      Path.join(@repo_root, "core/memory_surface"),
      Path.join(@repo_root, "core/replay_surface"),
      Path.join(@repo_root, "core/runtime_gateway")
    ]
  end
end
