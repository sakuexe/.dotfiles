--!nonstrict
-- Web search fallback for the launcher.
-- Every search gets a "Search DuckDuckGo" row. App matches always score positive,
-- so the negative score keeps this row at the bottom.

local function urlEncode(text)
  return (text:gsub("[^%w%-%._~]", function(c)
    return string.format("%%%02X", string.byte(c))
  end))
end

function onQuery(text)
  local query = text:match("^%s*(.-)%s*$")
  if query == "" then
    launcher.setResults(text, {})
    return
  end
  launcher.setResults(text, {
    { id = query, title = 'Search DuckDuckGo for "' .. query .. '"', glyph = "world-search", score = -1 },
  })
end

function onActivate(id)
  -- uwsm app gives the browser its own scope, so it survives a noctalia restart
  noctalia.runAsync({ "uwsm", "app", "--", "xdg-open", "https://duckduckgo.com/?q=" .. urlEncode(id) })
end
