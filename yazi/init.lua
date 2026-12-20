local prefix = os.getenv('HOME') .. '/repos/dotfiles/yazi/'

dofile(prefix .. 'ui.lua')
dofile(prefix .. 'key.lua')
dofile(prefix .. 'plugins.lua')

if rt.args.chooser_file then
  ps.sub('hover', function()
    if cx.active.current.hovered then
      ya.emit('yank', { cut = true })
      ps.unsub('hover')
    end
  end)
else
  require('session'):setup { sync_yanked = true }
end

if ya.target_os() ~= 'android' then
  ps.sub('cd', function()
    io.stderr:write('\27]7;file://archlinux/' .. cx.active.current.cwd.path .. '\27\\')
  end)
end

-- [[ previewers ]]

require('preview-audio'):setup()
require('preview-git'):setup()
require('preview-sqlite'):setup()
require('preview-systemd'):setup()
require('preview-torrent'):setup()
require('preview-typst'):setup()

require('preview-cbz'):setup({
  urls = {
    '*.{cbz,cbr}',
    '**/manga/**/*.{zip,rar}',
    '**/{smut,smut/WIP}/*.zip',
  },
})

require('preview-font'):setup({
  canvas_size = '750x800',
  font_size = 60,
  bg = 'white',
  fg = 'black',
  urls = {},
})

if os.getenv('YAZI_LOG') == 'debug' then
  if ya.iter then
    for f in rt.plugin.previewers:match() do
      -- ya.dbg(f.url, f.mime, f.run.name)
    end
  else
    for _, f in pairs(rt.plugin.previewers:match()) do
      -- ya.dbg(f.url, f.mime, f.run.name)
    end
  end
end

-- [[ other ]]

require('fs-info'):setup()
require('git'):setup()
require('nextension'):setup()
require('max-pane'):setup({ 's', 't' })
require('zoxide'):setup({ update_db = false })

require('spot'):setup({
  metadata_section = { hash_filesize_limit = 200, relative_time = true },
  plugins_section = { enable = true },
})

require('mime-ext.local'):setup({
  with_exts = {
    kdl = 'text/plain',
    mmd = 'text/plain',
    scm = 'text/plain',
    sql = 'text/plain',
    srt = 'text/plain',
    tex = 'text/plain',
    xml = 'text/plain',
    kra = 'image/kra',
  },
  fallback_file1 = true,
})

require('sort-by-location'):setup({
  default = { by = 'extension', reverse = false },
  keys = {
    mtime = { 's', 'm' },
    extension = { 's', 'e' },
    natural = { 's', 'n' },
  },
  { pattern = '.*/Pictures/.*', sort = { by = 'mtime', reverse = true } },
  { pattern = '.*/pic/.*', sort = { by = 'mtime', reverse = true } },
  { pattern = '.*/DCIM/.*', sort = { by = 'mtime', reverse = true } },
  { pattern = '.*/#lewd$', sort = { by = 'mtime', reverse = true } },
  { pattern = '.*/yt$', sort = { by = 'natural' } },
})

require('fchar'):setup({
  insensitive = true,
  skip_symbols = true,
  skip_prefix = {
    'yazi-',
    'spot-',
    'preview-',
    'dot-',
    'WhatsApp ',
    'helix-',
    'tree-sitter-',
    'temp.',
  },
  keys = { start = 'f' },
  aliases = {
    a = 'あア',
    b = 'ばびぶべぼバビブベボ',
    c = 'ちチ',
    d = 'だぢづでどダヂヅデド',
    e = 'えエ',
    g = 'がぎぐげごガギグゲゴ',
    h = 'はひふへほハヒフヘホ',
    i = 'いイ',
    j = 'じジ',
    k = 'かきくけこカキクケコ',
    m = 'まみむめもマミムメモ',
    n = 'なにぬねのんナニヌネノン',
    o = 'おオ',
    p = 'ぱぴぷぺぽパピプペポ',
    r = 'らりるれろラリルレロ',
    s = 'さしすせそサシスセソ',
    t = 'たつてとタツテト',
    u = 'うウ',
    w = 'わをワヲ',
    y = 'やゆよヤユヨ',
    z = 'ざずぜぞザズゼゾ',
  },
})
