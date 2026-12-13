local grid_side = {
  [true] = 6, -- fullscreen
  [false] = 3, -- windowed
}

do -- General config
  swayimg.mode = 'viewer'
  swayimg.enable_antialiasing = true
  swayimg.enable_decoration = true
  swayimg.enable_overlay = true
  swayimg.enable_exif_orientation = true
  swayimg.dnd_button = 'MouseRight'
  swayimg.format_conf = { video = { enable = false } }
end

do -- Image list configuration
  swayimg.imagelist.order = 'mtime'
  swayimg.imagelist.reverse = true
  swayimg.imagelist.recursive = false
  swayimg.imagelist.adjacent = false
  swayimg.imagelist.fsmon = true
end

do -- Text overlay configuration
  swayimg.text.font = 'monospace'
  swayimg.text.size = 20
  swayimg.text.spacing = 0
  swayimg.text.padding = 10
  swayimg.text.color = 0xffc0caf5
  swayimg.text.background = 0x00000000
  swayimg.text.shadow = 0x0d000000
  swayimg.text.timeout = 5
  swayimg.text.status_timeout = 3
end

do -- Image viewer mode
  swayimg.viewer.default_scale = 'fit'
  swayimg.viewer.default_position = 'center'
  swayimg.viewer.drag_button = 'MouseLeft'
  swayimg.viewer.set_window_background(0x33000000)
  swayimg.viewer.set_image_chessboard(20, 0xff333333, 0xff4c4c4c)
  swayimg.viewer.enable_centering = true
  swayimg.viewer.enable_loop = true
  swayimg.viewer.limit_preload = 1
  swayimg.viewer.limit_history = 1
  swayimg.viewer.mark_color = 0xff808080
  swayimg.viewer.text = {
    topleft = {
      'scale: {scale}',
      'size: {frame.width}x{frame.height} {sizehr}',
      'format: {format}',
    },
    topright = {},
    bottomleft = {},
    bottomright = {},
  }
  swayimg.viewer.pinch_factor = 1
end

do -- Key bindings / viewer
  local zoom = function(n)
    -- local pos = swayimg.get_mouse_pos()
    -- local aa = swayimg.is_antialiasing_on()
    -- swayimg.enable_antialiasing(false)
    -- swayimg.enable_antialiasing(aa)
    local scale = swayimg.viewer.scale
    scale = scale + (scale / n)
    swayimg.viewer.scale = scale -- , pos.x, pos.y)
  end
  local mov = function(x, y)
    local wnd = swayimg.get_window_size()
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(
      x == 0 and pos.x or math.floor(pos.x + wnd.width / x),
      y == 0 and pos.y or math.floor(pos.y + wnd.width / y)
    )
  end

  local vmap = swayimg.viewer.on_key

  -- TODO: w sets wallpaper
  vmap('q', swayimg.exit)
  vmap('space', function() swayimg.viewer.animation = not swayimg.viewer.animation end)
  vmap(',', function() swayimg.viewer.rotate(90) end)
  vmap('.', function() swayimg.viewer.rotate(270) end)
  vmap('Shift+less', function()
    swayimg.viewer.animation = false
    local f = swayimg.viewer.frame - 1
    swayimg.viewer.frame = (f < 0) and (swayimg.viewer.get_image().frames - 1) or f
  end)
  vmap('Shift+greater', function()
    swayimg.viewer.animation = false
    local f = swayimg.viewer.frame + 1
    swayimg.viewer.frame = (f >= swayimg.viewer.get_image().frames) and 0 or f
  end)

  vmap('i', function()
    if swayimg.text.visible then
      swayimg.text.visible = false
    else
      swayimg.text.visible = true
    end
  end)
  vmap('s', function() swayimg.viewer.set_fix_scale('width') end)
  vmap('d', function() swayimg.viewer.set_fix_scale('height') end)
  vmap({ 'Ctrl+KP_Add', 'KP_Add', 'plus', 'equal' }, function() zoom(10) end)
  vmap({ 'Ctrl+KP_Subtract', 'KP_Subtract', 'Shift+underscore', 'minus' }, function() zoom(-10) end)
  -- TODO: mov or change img based on zoom and gallery items
  vmap('h', function() mov(10, 0) end)
  -- vmap('j', function() mov(0, -10) end)
  -- vmap('k', function() mov(0, 10) end)
  vmap('l', function() mov(-10, 0) end)
  vmap('j', function() swayimg.viewer.open('next') end)
  vmap('k', function() swayimg.viewer.open('prev') end)
  vmap('r', swayimg.viewer.reset)
  vmap('Escape', function() swayimg.mode = 'gallery' end)
  vmap('y', function() os.execute(string.format('wl-copy %q', swayimg.viewer.get_image().path)) end)
  vmap(
    'd',
    function() os.execute(string.format('trash-put %q', swayimg.viewer.get_image().path)) end
  )
end

do -- Key bindings / gallery
  local gsize = function(n)
    local fs = swayimg.fullscreen
    if not fs then fs = false end
    if grid_side[fs] == nil then return end
    grid_side[fs] = grid_side[fs] + n ---@diagnostic disable-line: need-check-nil
    if grid_side[fs] < 2 then grid_side[fs] = 2 end ---@diagnostic disable-line: need-check-nil
    swayimg.gallery.thumb_size = math.floor(swayimg.get_window_size().width / grid_side[fs])
  end

  local gmap = swayimg.gallery.on_key

  gmap({ 'Ctrl+KP_Add', 'KP_Add', 'plus', 'equal' }, function() gsize(-1) end)
  gmap({ 'Ctrl+KP_Subtract', 'KP_Subtract', 'Shift+underscore', 'minus' }, function() gsize(1) end)
  gmap('q', function()
    if os.getenv('YAZI_ID') then
      os.execute(string.format('ya emit reveal %q', swayimg.gallery.get_image().path))
    end
    swayimg.exit()
  end)
  gmap('h', function() swayimg.gallery.select('left') end)
  gmap('j', function() swayimg.gallery.select('down') end)
  gmap('k', function() swayimg.gallery.select('up') end)
  gmap('l', function() swayimg.gallery.select('right') end)
  gmap('g', function() swayimg.gallery.select('first') end)
  gmap('Shift+g', function() swayimg.gallery.select('last') end)
  gmap('u', function() swayimg.gallery.select('pgup') end)
  gmap('d', function() swayimg.gallery.select('pgdown') end)
  gmap(
    'Shift+d',
    function() os.execute(string.format('trash-put %q', swayimg.gallery.get_image().path)) end
  )
  gmap('Escape', function() end)
  -- TODO: gallery bindings for: sort change, size change, hjkl

  -- SCROLLIG
  swayimg.viewer.on_scroll(function(kmods, horizontal, vertical)
    if kmods == 'Ctrl' then
      if vertical ~= 0 then
        local mouse = swayimg.get_mouse_pos()
        local scale = swayimg.viewer.scale
        swayimg.viewer.set_abs_scale(scale - scale * vertical / 5.0, mouse.x, mouse.y)
      end
    else
      -- move image across the window
      local pos = swayimg.viewer.get_position()
      swayimg.viewer.set_abs_position(
        pos.x - math.floor(horizontal * 100),
        pos.y - math.floor(vertical * 100)
      )
    end
  end)

  local scrollacc = 0
  swayimg.gallery.on_scroll(function(kmods, horizontal, vertical)
    if kmods == 'Ctrl' then
      -- zoom in/out
      if vertical ~= 0 and math.abs(vertical) + scrollacc > 2 then
        gsize(vertical / math.abs(vertical))
        scrollacc = 0
      else
        scrollacc = scrollacc + math.abs(vertical)
      end
    else
      -- select nearest thumbnail
      if horizontal ~= 0 and math.abs(horizontal) + scrollacc > 2 then
        swayimg.gallery.select(horizontal > 0 and 'left' or 'right')
        scrollacc = 0
      else
        scrollacc = scrollacc + math.abs(horizontal)
      end
      if vertical ~= 0 and math.abs(vertical) + scrollacc > 2 then
        swayimg.gallery.select(vertical > 0 and 'down' or 'up')
        scrollacc = 0
      else
        scrollacc = scrollacc + math.abs(vertical)
      end
    end
  end)
end

do -- Gallery mode
  swayimg.gallery.aspect = 'fill'
  -- swayimg.gallery.thumb_size = 350 -- set grid_side instead
  swayimg.gallery.padding_size = 0
  swayimg.gallery.border_size = 5
  swayimg.gallery.border_color = 0xff29a4bd
  swayimg.gallery.selected_scale = 1
  swayimg.gallery.selected_color = 0xff404040
  swayimg.gallery.unselected_color = 0xff202020
  swayimg.gallery.window_color = 0xff000000
  swayimg.gallery.cache = 100
  swayimg.gallery.preload = false
  swayimg.gallery.pstore = true
  swayimg.gallery.text = {
    topleft = { '[{list.index}/{list.total}] {name}' },
    topright = {},
    bottomleft = {},
    bottomright = {},
  }
end

do -- misc
  swayimg.fullscreen = true

  swayimg.viewer.on_image_change(function()
    local i = swayimg.viewer.get_image()
    if i and i.width < 500 then swayimg.antialiasing = false end
  end)

  -- fit to screen on resize
  local scaled = false
  swayimg.on_window_resize(function()
    swayimg.gallery.thumb_size =
      math.floor(swayimg.get_window_size().width / grid_side[swayimg.fullscreen])
    if swayimg.mode == 'viewer' and not scaled then
      swayimg.viewer.set_fix_scale('fit')
      scaled = true
    end
  end)

  swayimg.on_initialized(
    function()
      swayimg.gallery.thumb_size =
        math.floor(swayimg.get_window_size().width / grid_side[swayimg.fullscreen])
    end
  )
end
