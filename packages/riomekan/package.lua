return {
  name    = "riomekan",
  version = "1.0",
  summary = "Riomekan TrueType font",
  -- Hand-staged payload (no upstream): the tree under ~/riomekan was
  -- tarred verbatim, minus the .ttf.bak sibling. Version comes from
  -- the font name table (nameID5 = "1.0"), family "Riomekan".
  -- fontconfig is declared because it is what consumes the file:
  -- apps resolve it through fc (zeta does not run fc-cache; fontconfig
  -- falls back to directory scanning, so the font is usable without
  -- a manual fc-cache, which just speeds up the first lookup).
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/riomekan/riomekan-1.0.tar.gz",
  sha256  = "abc40713c526b8accf09b50694c4bc05404f3550ba862bf2dd37309b95a1fe32",
  deps    = { "fontconfig" },
  archive = { strip = 1 },
  test    = function(p)
    local f = p.install_root .. "/usr/share/fonts/riomekan.ttf"
    p:run("test -s " .. f)
    p:run("fc-query -f '%{family}' " .. f .. " | grep -q Riomekan")
  end,
}
