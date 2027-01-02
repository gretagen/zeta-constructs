return {
  name    = "chronos",
  version = "1.9.9",
  summary = "btrfs generation manager for Haliade system (Limine boot entries)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/chronos/chronos-1.9.9.tar.gz",
  sha256  = "6fda3da62116cb3777d66d2885f9095de88be732ee179d3d976ef0b2b1996f52",
  deps    = { "bash", "btrfs-progs", "util-linux" },
  archive = { strip = 1 },
  test = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/chronos && bash -n " .. p.install_root .. "/usr/bin/chronos && grep -q bootable_modules_kernel " .. p.install_root .. "/usr/bin/chronos && grep -q cmd_remove_all " .. p.install_root .. "/usr/bin/chronos && grep -q cmd_prune_old " .. p.install_root .. "/usr/bin/chronos")
  end,
}
