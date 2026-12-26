---@diagnostic disable: undefined-global

-- local pandoc = pandoc
-- local FORMAT = FORMAT

function Strong(el)
  return el.content
end

function Emph(el)
  return el.content
end

if FORMAT:match 'typst' then
  -- remove <...>
  function Header(el)
    -- el.content[1]:gsub('%s[0-9]+%.%s', '')
    el.content:insert('\n\n')
    el.attr = pandoc.Attr()
    if el.level > 2 then
      el.level = 2
    end
    -- print(el.content)
    return el
    -- return pandoc.RawBlock('typst', pandoc.write(pandoc.Pandoc({ el }), 'typst') .. '\n')
  end

  function Table(el)
    el.colspecs = el.colspecs:map(function()
      return pandoc.List { pandoc.AlignDefault }
    end)

    if #el.head.rows == 0 then
      return nil
    end

    if #el.bodies == 0 then
      el.bodies:insert({
        attr = pandoc.Attr(),
        row_head_columns = 0,
        head = pandoc.List(),
        body = el.head.rows:clone(),
      })
    else
      local merged = el.head.rows:clone()
      merged:extend(el.bodies[1].body)
      el.bodies[1].body = merged
    end

    el.head = pandoc.TableHead()

    -- Render the single table element to a Typst string
    local typst_code = pandoc.write(pandoc.Pandoc({ el }), 'typst')

    typst_code = typst_code:gsub('^#figure%(\n%s+align%(.*%)%[%s*', '') -- #figure(align(...))
    typst_code = typst_code:gsub('%s+align: %([^)]*%),', '') -- align: (auto, ...),
    typst_code = typst_code:gsub('%s+%)%]\n%s+,?%s*kind:%s*table%s*%)%s*$', '\n)')

    return pandoc.RawBlock('typst', typst_code)
  end
end
