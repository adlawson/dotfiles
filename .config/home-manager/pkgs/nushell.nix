{ ... }:

{
  programs.nushell = {
    enable = true;
    extraConfig = ''
      # Fish-style path: ancestors shortened to 1 char, last 2 dirs shown full
      def fish_path [] {
        let home = $env.HOME
        let cwd = $env.PWD

        let display = if ($cwd == $home) {
          "~"
        } else if ($cwd | str starts-with ($home + "/")) {
          "~" + ($cwd | str substring ($home | str length)..)
        } else {
          $cwd
        }

        let is_abs = not ($display | str starts-with "~")
        let parts = ($display | split row "/" | where {|p| ($p | str length) > 0})
        let n = ($parts | length)

        if $n <= 2 {
          if $is_abs { "/" + ($parts | str join "/") } else { $parts | str join "/" }
        } else {
          let short = ($parts | first ($n - 2) | each {|p| $p | str substring 0..1})
          let full = ($parts | last 2)
          let joined = ($short | append $full | str join "/")
          if $is_abs { "/" + $joined } else { $joined }
        }
      }

      # Git branch name, or short commit hash when HEAD is detached
      def git_branch [] {
        let r = (do { ^git rev-parse --abbrev-ref HEAD } | complete)
        if $r.exit_code != 0 { return "" }
        let branch = ($r.stdout | str trim)
        if $branch == "HEAD" {
          let h = (do { ^git rev-parse --short HEAD } | complete)
          if $h.exit_code == 0 { $h.stdout | str trim } else { "" }
        } else {
          $branch
        }
      }

      # Linked git worktree name, or empty string in the main worktree
      def git_worktree [] {
        let r = (do { ^git rev-parse --git-dir } | complete)
        if $r.exit_code != 0 { return "" }
        let git_dir = ($r.stdout | str trim)
        if ($git_dir | str contains "/worktrees/") {
          $git_dir | split row "/worktrees/" | last | split row "/" | first
        } else {
          ""
        }
      }

      # Nix dev shell name, or empty string when not in a nix shell
      def nix_env [] {
        if not ("IN_NIX_SHELL" in $env) { return "" }
        if "name" in $env { $env.name } else { "nix" }
      }

      $env.PROMPT_COMMAND = {||
        let yellow = "#eed49f"
        let green  = "#a6da95"
        let blue   = "#8aadf4"
        let dark   = "#363a4f"

        let nix_name  = (nix_env)
        let path_text = (fish_path)
        let branch    = (git_branch)
        let worktree  = (git_worktree)

        let git_text = if ($branch | is-empty) {
          ""
        } else if ($worktree | is-empty) {
          $branch
        } else {
          $"($worktree)/($branch)"
        }

        mut segs = []
        if not ($nix_name | is-empty) { $segs = ($segs | append {text: $nix_name, bg: $yellow}) }
        $segs = ($segs | append {text: $path_text, bg: $green})
        if not ($git_text | is-empty) { $segs = ($segs | append {text: $git_text, bg: $blue}) }

        let segs = $segs
        let rendered = ($segs | enumerate | each {|item|
          let seg = $item.item
          let sep = if $item.index > 0 {
            let prev_bg = ($segs | get ($item.index - 1)).bg
            $"(ansi {fg: $prev_bg, bg: $seg.bg})\u{E0B0}"
          } else { "" }
          $"($sep)(ansi {fg: $dark, bg: $seg.bg}) ($seg.text) "
        } | str join)

        let last_bg = ($segs | last).bg
        let end_arrow = $"(ansi reset)(ansi {fg: $last_bg})\u{E0B0}(ansi reset)"

        $"╭╌($rendered)($end_arrow)\n"
      }

      $env.PROMPT_INDICATOR           = {|| $"(ansi {fg: '#bcc0cc'})╰╌▷(ansi reset) " }
      $env.PROMPT_INDICATOR_VI_INSERT = {|| " " }
      $env.PROMPT_INDICATOR_VI_NORMAL = {|| " " }
      $env.PROMPT_MULTILINE_INDICATOR = {|| "::: " }

      $env.TRANSIENT_PROMPT_COMMAND   = {|| $"(ansi {fg: '#bcc0cc'})  ▷(ansi reset)" }
      $env.TRANSIENT_PROMPT_INDICATOR = {|| " " }
    '';
  };
}
