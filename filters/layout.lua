--[[
layout.lua: turns the content contract's blocks into page layout.

Runs during `quarto render` and `quarto preview`, before Quarto's own
processing. It never changes what a topic says, only how it's laid out.
Topics are checked against the contract first by tools/validate-topic-files,
so this filter can assume they're well formed.

What it does now (HTML):
- Title: gives the topic's level-1 heading the front matter `id` as its ID.
- Description: prints the front matter `description` as the first
  paragraph under the title.
- pair: splits the block into a text column and a screenshot column.
  The 60/40 widths are set in styles/style.css.
- steps: numbers the steps continuously. Every pair inside a steps block
  breaks the Markdown list into separate lists, so this filter counts the
  steps in order and tells each list which number to start at. Writers can
  type 1. for every step.
- prereq, result, note, and warning: print a fixed label at the top of
  the block ("Before you begin", "Result", "Note", "Warning"), so writers
  don't type one.

What it does in the PDF (Typst):
- pair: a phone screenshot sits beside its text in the same 60/40
  columns. A wider screenshot goes below its text, centered, and stays on
  the same page as its text. See
  pair_typst below.
- A standalone screenshot or diagram stays on the same page as the
  paragraph before it.
- Part headings: moves the ## and deeper headings in a part file (a
  section such as Get started) down one level. See part_headings below.
- Topic links: points links to other topics (such as
  get-started-companion-setup.md) at the topic's title in the PDF. See
  topic_links below.

- prereq, result, note, and warning: a labeled block with a colored rule
  down the left side (labeled-block in pdf/typst-show.typ).

Still to come: `screen-loop` video.
]]

local stringify = pandoc.utils.stringify

-- Is this block the pair's screenshot: a figure, a loop, or a paragraph
-- holding nothing but an image?
local function is_media(b)
  if b.t == "Figure" then return true end
  if b.t == "Div" and b.classes:includes("screen-loop") then return true end
  if b.t == "Para" or b.t == "Plain" then
    local images, other = 0, 0
    for _, il in ipairs(b.content) do
      if il.t == "Image" then
        images = images + 1
      elseif il.t ~= "Space" and il.t ~= "SoftBreak" and il.t ~= "LineBreak" then
        other = other + 1
      end
    end
    return images > 0 and other == 0
  end
  return false
end

-- Number the steps in a steps block continuously: walk its lists in
-- document order, including lists inside pairs, and start each list one
-- past the last step before it.
local function number_steps(div)
  local count = 0
  local function visit(blocks)
    for _, b in ipairs(blocks) do
      if b.t == "OrderedList" then
        b.start = count + 1
        count = count + #b.content
      elseif b.t == "Div" then
        visit(b.content)
      end
    end
  end
  visit(div.content)
  return div
end

-- Fixed labels for task blocks. Writers never type these.
local labels = {
  prereq = "Before you begin",
  result = "Result",
  note = "Note",
  warning = "Warning",
}

local function label(div, text)
  -- In the PDF, the block becomes labeled-block from pdf/typst-show.typ,
  -- which draws the label and the rule beside the block.
  if quarto and quarto.doc.is_format("typst") then
    local kind = div.classes[1]
    local out = pandoc.Blocks {
      pandoc.RawBlock("typst", "#labeled-block(\"" .. kind .. "\", [" .. text .. "])["),
    }
    out:extend(div.content)
    out:insert(pandoc.RawBlock("typst", "]"))
    return pandoc.Div(out)
  end
  local p = pandoc.Para { pandoc.Strong { pandoc.Str(text) } }
  div.content:insert(1, pandoc.Div({ p }, pandoc.Attr("", { "block-label" })))
  return div
end

-- Width and height of a PNG in pixels, read from its header, or nil.
local function png_size(path)
  local dir = (quarto and quarto.project and quarto.project.directory) or "."
  if path:sub(1, 1) == "/" then path = dir .. path end
  local f = io.open(path, "rb")
  if not f then return nil end
  local head = f:read(24)
  f:close()
  if not head or #head < 24 or head:sub(2, 4) ~= "PNG" then return nil end
  local function u32(i)
    local a, b, c, d = head:byte(i, i + 3)
    return ((a * 256 + b) * 256 + c) * 256 + d
  end
  return u32(17), u32(21)
end

-- The first image in a list of blocks, or nil.
local function first_image(blocks)
  local found
  pandoc.Blocks(blocks):walk { Image = function(img)
    if not found then found = img end
  end }
  return found
end

-- In the PDF, a pair with a phone screenshot (portrait) gets the same
-- 60/40 columns as the web. A pair with a wider screenshot, such as a web
-- page, puts the text first and the screenshot below it, centered, at 75%
-- of the column width. A screenshot can set its own PDF width with a
-- pdf-width attribute, such as pdf-width="60%".
local function pair_typst(text, media)
  local img = first_image(media)
  local w, h
  if img then w, h = png_size(img.src) end
  local portrait = w and h and h > w * 1.3
  if portrait then
    local out = pandoc.Blocks { pandoc.RawBlock("typst", "#grid(columns: (3fr, 2fr), column-gutter: 0.3in, [") }
    out:extend(text)
    out:insert(pandoc.RawBlock("typst", "], ["))
    out:extend(media)
    out:insert(pandoc.RawBlock("typst", "])"))
    return out
  end
  -- The whole pair is one unbreakable block, so a step always stays on the
  -- same page as the screenshot below it. The block needs width: 100%.
  -- Without it, Typst makes an unbreakable block only as wide as its
  -- widest line of text, and the screenshot is centered in that instead
  -- of on the page.
  local width = (img and img.attributes["pdf-width"]) or "75%"
  local out = pandoc.Blocks { pandoc.RawBlock("typst", "#block(breakable: false, width: 100%)[") }
  out:extend(text)
  out:insert(pandoc.RawBlock("typst", "#align(center, box(width: " .. width .. ")["))
  out:extend(media)
  out:insert(pandoc.RawBlock("typst", "])"))
  out:insert(pandoc.RawBlock("typst", "]"))
  return out
end

local function pair(div)
  local text, media = pandoc.Blocks {}, pandoc.Blocks {}
  for _, b in ipairs(div.content) do
    if is_media(b) then media:insert(b) else text:insert(b) end
  end
  if quarto and quarto.doc.is_format("typst") then
    return pandoc.Div(pair_typst(text, media))
  end
  div.content = pandoc.Blocks {
    pandoc.Div(text, pandoc.Attr("", { "pair-text" })),
    pandoc.Div(media, pandoc.Attr("", { "pair-media" })),
  }
  return div
end

-- In the PDF, keep a standalone screenshot or diagram on the same page as
-- the paragraph just before it, which usually introduces it.
local function keep_with_previous(blocks)
  local out = pandoc.Blocks {}
  for _, b in ipairs(blocks) do
    local prev = out[#out]
    if is_media(b) and prev and prev.t == "Para" then
      out:remove(#out)
      out:insert(pandoc.RawBlock("typst", "#block(breakable: false, width: 100%)["))
      out:insert(prev)
      out:insert(b)
      out:insert(pandoc.RawBlock("typst", "]"))
    else
      out:insert(b)
    end
  end
  return out
end

-- In the PDF, Quarto gives each part file's ## headings a fixed level 2,
-- so `#set heading(offset: 1)` in pdf/typst-show.typ doesn't move them.
-- Level 2 is the chapter title style, which starts a new page. Moving
-- them down one level here gives them the normal ## style, and the
-- bookmarks still list them under the part, before its chapters. Quarto
-- wraps each part file's content in a div with the class
-- quarto-book-part.
function part_headings(blocks)
  return blocks:walk { Div = function(d)
    if d.classes:includes("quarto-book-part") then
      return d:walk { Header = function(h)
        if h.level >= 2 then
          h.level = h.level + 1
          return h
        end
      end }
    end
  end }
end

-- In the PDF, Quarto turns a link to another topic (such as
-- get-started-companion-setup.md) into a link to that topic's title only
-- when the topic comes earlier in the book. A link to a later topic stays a
-- link to the .md file, and the PDF viewer reports it as an invalid
-- address. topic_links points every such link at the topic's title, or at
-- the heading named after the #, so links work in both directions. A part
-- file's title gets no label from Quarto, so part_labels adds one.
local title_ids = {}

local function title_id(file)
  if title_ids[file] ~= nil then return title_ids[file] end
  local dir = (quarto and quarto.project and quarto.project.directory) or "."
  local id = false
  for _, path in ipairs { dir .. "/docs/" .. file, dir .. "/" .. file } do
    local f = io.open(path, "r")
    if f then
      local doc = pandoc.read(f:read("a"), "markdown")
      f:close()
      for _, b in ipairs(doc.blocks) do
        if b.t == "Header" and b.level == 1 then id = b.identifier break end
      end
      break
    end
  end
  title_ids[file] = id
  return id
end

function topic_links(blocks)
  return blocks:walk { Link = function(l)
    local file, anchor = l.target:match("^([%w%-_]+%.md)#?(.*)$")
    if not file then return nil end
    local id = (anchor ~= "" and anchor) or title_id(file)
    if id then
      l.target = "#" .. id
      return l
    end
  end }
end

function part_labels(blocks)
  return blocks:walk { Div = function(d)
    if not d.classes:includes("quarto-book-part") then return nil end
    for i, b in ipairs(d.content) do
      if b.t == "Header" and b.level == 1 and b.identifier ~= "" then
        d.content:insert(i + 1, pandoc.RawBlock("typst", "#metadata(none) <" .. b.identifier .. ">"))
        return d
      end
    end
  end }
end

function Pandoc(doc)
  local id = doc.meta.id and stringify(doc.meta.id) or nil
  local desc = doc.meta.description

  local shortdesc = desc and pandoc.Div(pandoc.Para(desc), pandoc.Attr("", { "shortdesc" }))

  -- In a Quarto book, Quarto has already moved the title out of the body
  -- and into the page header by the time this filter runs, so the
  -- description goes first in the body, right under that header. Outside
  -- Quarto, the title is still in the body; it gets the topic's id and the
  -- description goes right after it.
  local blocks = pandoc.Blocks {}
  local done_title = false
  for _, b in ipairs(doc.blocks) do
    blocks:insert(b)
    if not done_title and b.t == "Header" and b.level == 1 then
      done_title = true
      if id and id ~= "" and b.identifier == "" then b.identifier = id end
      if shortdesc then blocks:insert(shortdesc) end
    end
  end
  if not done_title and shortdesc then blocks:insert(1, shortdesc) end
  doc.blocks = blocks

  -- Number steps first, while each step is still in writing order, then
  -- split the pairs into columns.
  doc.blocks = doc.blocks:walk { Div = function(d)
    if d.classes:includes("steps") then return number_steps(d) end
  end }
  doc.blocks = doc.blocks:walk { Div = function(d)
    if d.classes:includes("pair") then return pair(d) end
  end }
  if quarto and quarto.doc.is_format("typst") then
    doc.blocks = keep_with_previous(doc.blocks)
    doc.blocks = part_headings(doc.blocks)
    doc.blocks = part_labels(doc.blocks)
    doc.blocks = topic_links(doc.blocks)
  end
  doc.blocks = doc.blocks:walk { Div = function(d)
    for class, text in pairs(labels) do
      if d.classes:includes(class) then return label(d, text) end
    end
  end }
  return doc
end
