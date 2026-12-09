-- 流行顔文字パネル v0.1.0（EmojiPlugin）
-- 内置词库离线可用；在线词库 panel.tsv（分类\t颜文字）经 jsDelivr 更新，
-- 按分类聚合存 host.config（kc:<分类>），更新后需开关一次插件面板才刷新（宿主行为）。
local plugin = {}

local DEFAULT_DICT_URL = "https://cdn.jsdelivr.net/gh/zero0sir/jp-kaomoji-dict@main/panel.tsv"
local FALLBACK_DICT_URL = "https://raw.githubusercontent.com/zero0sir/jp-kaomoji-dict/main/panel.tsv"

local ORDER = { "流行", "笑・草", "泣・ぴえん", "照れ・推し", "挨拶・日常", "謝罪・焦り", "怒・真顔", "動物", "驚き・応援" }
local BUILTIN = {
  ["流行"] = {
    "( ˶ˆᗜˆ˵ )",
    "ദ്ദി(˵ •̀ ᴗ - ˵ ) ✧",
    "₍ᐢ. .ᐢ₎",
    "( ᐢ ̥_ ̫ _ ̥ᐢ )",
    "( ᴗ ̫ ᴗ )",
    "꒰ᐢ. ̫ .ᐢ꒱",
    "( ;ᯅ; )",
    "՞ ⸝⸝> ̫ <⸝⸝ ՞",
    "(ˆ ̳ , ̫ , ̳ˆ)",
    "૮ ˶ᵔ ᵕ ᵔ˶ ა",
    "˙ᵕ˙",
    "ˊᵕˋ",
    "˘͈ ᵕ ˘͈",
    "ꪔ̤̮",
    "( ˙꒳˙ )",
    "(՞ . .՞)੭",
    "( ◜◡◝ )",
    "( ¯꒳¯ )ᐝ",
    "( ˙o˙ )",
    "( ᴗ ̫ ᴗ )ᶻᶻᶻ",
    "໒꒱. ﾟ",
    "˗ˋˏ ♡ ˎˊ˗",
    "⋆˙⟡",
    "୨୧",
    "( ߹꒳߹ )",
    "₍ᐢ ɞ̴̶̷.̮ɞ̴̶̷ ᐢ₎",
    "ᐡ o̴̶̷̤ ﻌ o̴̶̷̤ ᐡ",
    "(ᐡඉ́ ̫ ඉ̀ᐡ)",
    "⸝⸝o̴̶̷̥᷅ ̫ o̴̶̷̥᷅⸝⸝",
    "( ⸝⸝´꒳`⸝⸝ )",
    "𐔌՞ ܸ.ˬ.ܸ՞𐦯",
    "(˶ᵔ ᵕ ᵔ˶)",
    "( ´͈ ᵕ `͈ )",
    "( ˙˘˙ )",
    "( ᐡ｡• ·̫ •｡ᐡ )",
    "( ᐢ. ̫ .ᐢ )",
    "꒰ ՞•ﻌ•՞ ꒱",
    "( ˶ˆ꒳ˆ˵ )",
    "（ ᗜ ‸ ᗜ ）",
    "(ˊᗜˋ)",
    "٩(ˊᗜˋ*)و ✧",
    "(ᗜˬᗜ)",
    "(˶˃ ᵕ ˂˶)",
    "( ´ ꒳ ` )",
    "( ¯꒳¯ )",
    "( ˙-˙ )",
    "ദ്ദി ˉ͈̀꒳ˉ͈́ )✧",
    "( •̀ω•́ )✧",
    "₍ᐢ•ﻌ•ᐢ₎",
    "(ᐡ ᐧ ﻌ ᐧ ᐡ)",
  },
  ["笑・草"] = {
    "(*ˊᵕˋ*)♡",
    "(๑˃̵ᴗ˂̵)و",
    "٩(ˊᗜˋ*)و",
    "( ˶ˆ꒳ˆ˵ )ｴﾍﾍ",
    "⸜( ´ ꒳ ` )⸝",
    "( ˙꒳˙ᐢ )",
    "(˶' ᵕ ' ˶)",
    "✧*｡٩(ˊᗜˋ*)و✧*｡",
    "( ੭˙ᗜ˙)੭",
    "草",
    "(ˊᗜˋ*)",
    "ꉂ(ˊᗜˋ*)",
    "(ﾉ∀`)",
    "(≧▽≦)",
    "(*´▽｀*)",
    "(＾▽＾)",
    "(*^▽^*)",
    "(o^▽^o)",
    "(´｡• ᵕ •｡`)",
    "(⌒▽⌒)☆",
    "(☆▽☆)",
    "( ´ ▽ ` )",
    "(｡•̀ᴗ-)✧",
    "ヽ(＾Д＾)ﾉ",
    "(•‿•)",
    "(・∀・)",
    "◉‿◉",
    "｡◕‿◕｡",
    "(✷‿✷)",
    "ʘ‿ʘ",
    "(θ‿θ)",
    "(. ❛ ᴗ ❛.)",
    "(◔‿◔)",
    "(◕ᴗ◕✿)",
    "(ʘᴗʘ✿)",
    "(人 •͈ᴗ•͈)",
    "( ╹▽╹ )",
    "(◍•ᴗ•◍)",
    "(✯ᴗ✯)",
    "ಡ ͜ ʖ ಡ",
    "(ㆁωㆁ)",
    "<(￣︶￣)>",
    "(✿^‿^)",
    "( ꈍᴗꈍ)",
    "(*´ω｀*)",
    "(◡ ω ◡)",
    "( ´◡‿ゝ◡`)",
    "(◠‿◕)",
    "(ﾉ◕ヮ◕)ﾉ*.✧",
    "(人*´∀｀)｡*ﾟ+",
    "✧◝(⁰▿⁰)◜✧",
    "(◠‿・)—☆",
    "ᕕ( ᐛ )ᕗ",
    "( ᐛ )",
    "ᐕ)ﾉ",
  },
  ["泣・ぴえん"] = {
    "。°(°´ᯅ`°)°。",
    "( ´•̥̥̥ω•̥̥̥` )",
    "(´；ω；｀)",
    "(ᗒᗣᗕ)՞",
    "(*꒦ິ꒳꒦ີ)",
    "( ᵕ̩̩ㅅᵕ̩̩ )",
    "(՞߹ - ߹՞)",
    "(˶˃ ˂˶)",
    "(⸝⸝o̴̶̷᷄ o̴̶̷̥᷅⸝⸝)",
    "🫶( ; ; )",
    "( ᵒ̴̶̷̥́ _ᵒ̴̶̷̣̥̀ )",
    "(՞ o̴̶̷̤ ̫ o̴̶̷̤ ՞)",
    "( TДT)",
    "( ；ᵕ； )",
    "߹𖥦߹",
    "( ᵒ̴̶̷̥́ ᵕ ᵒ̴̶̷̣̥̀ )",
    "(´；ω；`)",
    "(╥﹏╥)",
    "(｡•́︿•̀｡)",
    "(つω`｡)",
    "(ノД`)・゜・。",
    "(っ˘̩╭╮˘̩)っ",
    "(ಥ_ಥ)",
    "(；＿；)",
    "(｡•́へ•̀｡)",
    "(இдஇ; )",
    "( ；∀；)",
    "•́  ‿ ,•̀",
    "ಥ‿ಥ",
    "ʕ´• ᴥ•̥`ʔ",
    "༎ຶ‿༎ຶ",
    "(╯︵╰,)",
    "(･ัω･ั)",
    "Ó╭╮Ò",
    "( ･ั﹏･ั)",
    "(｡ŏ﹏ŏ)",
    "(｡ﾉω＼｡)",
    "(´ . .̫ . `)",
    "(๑´•.̫ • `๑)",
    "ಥ╭╮ಥ",
    "(ᗒᗩᗕ)",
    "( ≧Д≦)",
    ".·´¯`(>▂<)´¯`·.",
    "༼;´༎ຶ ۝ ༎ຶ༽",
    "(´;︵;`)",
    "ಥ_ಥ",
    "( ⚈̥̥̥̥̥́⌢⚈̥̥̥̥̥̀)",
    "｡:ﾟ(;´∩`;)ﾟ:｡",
    "(༎ຶ ෴ ༎ຶ)",
    "( ꈨຶ ˙̫̮ ꈨຶ )",
  },
  ["照れ・推し"] = {
    "(˶ᵔ ᵕ ᵔ˶)♡",
    "(⌯˃̶᷄ ⁻̫ ˂̶᷄⌯)",
    "( ˶ ᷇𖥦 ᷆ ˵ )",
    "⸜( •⌄• )⸝",
    "_(┐「ε:)_",
    "(⁄ ⁄•⁄ω⁄•⁄ ⁄)",
    "(*ﾉωﾉ)",
    "(〃▽〃)",
    "(*´艸`*)",
    "(˶ˊᵕˋ)੭♡",
    "(๑'ᵕ'๑)⸝*",
    "(*˘︶˘*).｡*♡",
    "( ◜‿◝ )♡",
    "♡(> ਊ <)♡",
    "(⸝⸝ᵕᴗᵕ⸝⸝)",
    "(*´꒳`*)",
    "(ᐡᴗ͈ ·̫ ᴗ͈ᐡ)",
    "꒰ ᐡᴗ͈ ·̫ ᴗ͈ᐡ ꒱",
    "( ᐡ- ﻌ •ᐡ )♡",
    "(●♡∀♡)",
    "(๑♡⌓♡๑)",
    "(｡♡‿♡｡)",
    "(✿ ♡‿♡)",
    "(｡･ω･｡)ﾉ♡",
    "(◍•ᴗ•◍)❤",
    "(♡ω♡ ) ~♪",
    "꒰⑅ᵕ༚ᵕ꒱˖♡",
    "♡˖꒰ᵕ༚ᵕ⑅꒱",
    "♡(ӦｖӦ｡)",
    "♥╣[-_-]╠♥",
    "(´∩｡• ᵕ •｡∩`)",
    "ෆ╹ .̮ ╹ෆ",
    "(灬º‿º灬)♡",
    "(｡・//ε//・｡)",
    "(〃ﾟ3ﾟ〃)",
    "(´ε｀ )",
    "(ʃƪ＾3＾）",
    "(◕દ◕)",
    "(~￣³￣)~",
    "( ˘ ³˘)♥",
    "(*＾3＾)/～♡",
    "(っ˘з(˘⌣˘ )",
    "(●’3)♡(ε`●)",
    "(๑˙❥˙๑)",
    "(◍•ᴗ•◍)✧*。",
    "( ˶ ❛ ꁞ ❛ ˶ )",
    "(｡･･｡)",
    "(〃ω〃)",
    "(///ω///)",
    "(*/▽＼*)",
  },
  ["挨拶・日常"] = {
    "(՞•֊•՞)",
    "₍ᐢ..ᐢ₎⊹",
    "(๑´ڡ`๑)",
    "( *¯ ꒳¯*)ﾉｼ",
    "₍ᐢ.ˬ.ᐢ₎",
    "(｡･ω･)ﾉﾞ",
    "ヾ(・ω・*)",
    "( ´ ▽ ` )ﾉ",
    "(*・ω・)ノ",
    "(∪｡∪)｡｡｡zzZ",
    "(－ω－) zzZ",
    "( ˘ω˘ )",
    "(っ˘ω˘ς )",
    "(ᵕ﹏ᵕ)",
    "(｡･∀･)ﾉﾞ",
    "ヾ(＾∇＾)",
    "(￣▽￣)ノ",
    "(o´ω`o)ﾉ",
    "(｡-ω-)ﾉ",
    "(¦3[▓▓]",
    "(๑-﹏-๑)",
    "( -ω- )",
    "ヾ(˙❥˙)ﾉ",
    "(・∀・)ノ",
    "(*´∀｀)ﾉ",
    "(｡･∀･)ﾉ",
    "(o・・o)/~",
    "(*´人｀*)",
    "(人´∀｀)",
    "(ㅅ´ ˘ `)",
    "(人´ω｀*)",
    "(｡-人-｡)",
    "(*ᴗ͈ˬᴗ͈)ꕤ",
    "(๑>◡<๑)",
    "( ´͈ ᵕ `͈ )♡",
    "(人´▽`*)♪",
    "(－_－) Zzz",
    "(￣o￣) . z Z",
    "(－.－)…zzz",
  },
  ["謝罪・焦り"] = {
    "(*_ _)ﾍﾟｺﾘ",
    "(ᴗ͈ˬᴗ͈)",
    "( ᵕᴗᵕ )",
    "(;ŏ﹏ŏ)",
    "(・_・;)",
    "(￣▽￣;)",
    "(；´Д｀)",
    "(๑•﹏•)",
    "(;^ω^)",
    "(・_・ヾ",
    "(｡•́_•̀｡)",
    "(・・?)",
    "(´・ω・`)",
    "(・・;)",
    "(；・∀・)",
    "┐(´д｀)┌",
    "(•ิ_•ิ)?",
    "⊙﹏⊙",
    "╏ ” ⊚ ͟ʖ ⊚ ” ╏",
    "(╬☉д⊙)⊰⊹ฺ",
    "(●´⌓`●)",
    "ミ●﹏☉ミ",
    "(⊙_◎)",
    "ヘ（。□°）ヘ",
    "(*﹏*;)",
    "(＠_＠;)",
    "(ꏿ﹏ꏿ;)",
    "(*・～・*)",
    "(˘･_･˘)",
    "(• ▽ •;)",
    "(;;;・_・)",
    "(・–・;)ゞ",
    "(^～^;)ゞ",
    "(￣ヘ￣;)",
    "(─.─||）",
    "(ー_ー゛)",
    "(٥↼_↼)",
    "(-_-メ)",
    "(-_-;)・・・",
    "(´-﹏-`；)",
  },
  ["怒・真顔"] = {
    "( ｀Д´)",
    "(#｀皿´)",
    "(╬ಠ益ಠ)",
    "(๑•̀д•́๑)",
    "(ง'̀-'́)ง",
    "( ･̆⤙･̆ )",
    "(`-´ )プン",
    "( ˘•ω•˘ )",
    "( `꒳´ )",
    "(¬_¬)",
    "(눈_눈)",
    "( ˙-˙ )౨",
    "( ｰ̀֊ｰ́ )",
    "(｀・ω・´)",
    "(≧ヘ≦)",
    "(｀ε´)",
    "(•̀へ•́╮)",
    "( `ω´ )",
    "(╬≖_≖)",
    "(ㆆ_ㆆ)",
    "( ´_ゝ`)",
    "( •̅_•̅ )",
    "(¬_¬)ﾉ",
    "( ｰ̀дｰ́ )",
    "(#`Д´)ﾉ",
    "(；￣Д￣)",
    "( ˘•_•˘ )",
    "( ･᷄ὢ･᷅ )",
    "( ꒪⌓꒪)",
    "(◞‸◟ )",
    "(＃｀皿´)",
    "(￣ヘ￣)",
  },
  ["動物"] = {
    "(=^･ω･^=)",
    "ฅ^•ﻌ•^ฅ",
    "ʕ•ᴥ•ʔ",
    "(ᵔᴥᵔ)",
    "( ˙³˙)",
    "ʕっ•ᴥ•ʔっ",
    "(=^-ω-^=)",
    "ฅ(＾・ω・＾ฅ)",
    "U・ᴥ・U",
    "(•ө•)♡",
    "Ꮚ˘ ꈊ ˘ Ꮚ",
    "(◕ᴥ◕)",
    "(´(ｪ)｀）",
    "(*￣(ｴ)￣*)",
    "ʕ ꈍᴥꈍʔ",
    "ʕ´•ᴥ•`ʔ",
    "(=｀ω´=)",
    "／(･ × ･)＼",
    "(・Θ・)",
    "V●ᴥ●V",
    "▼・ᴥ・▼",
    "U ´꓃ ` U",
    "(◠ᴥ◕ʋ)",
    "◖⚆ᴥ⚆◗",
    "( ͡°ᴥ ͡° ʋ)",
    "U^ｪ^U",
    "(=^･ｪ･^=)",
    "(=｀ェ´=)",
    "(￣(ｴ)￣)ﾉ",
    "(・(ｪ)・）",
    "(≧(ｴ)≦ )",
    "ʕ º ᴥ ºʔ",
    "ʕ·ᴥ·ʔ",
    "(✪㉨✪)",
    "(´・(oo)・｀)",
    "(^._.^)ﾉ",
    "～>`)～～～",
    "…ᘛ⁐̤ᕐᐷ",
    "Ƹ̵̡Ӝ̵̨̄Ʒ",
    "-ᄒᴥᄒ-",
    "くコ:彡",
  },
  ["驚き・応援"] = {
    "Σ(ﾟДﾟ)",
    "(⊙_⊙)",
    "Σ(･ω･ﾉ)ﾉ",
    "(ﾟдﾟ)",
    "(๑°ㅁ°๑)‼",
    "(๑•̀ㅂ•́)و✧",
    "٩( 'ω' )و",
    "(ง •̀_•́)ง",
    "( •̀ᴗ•́ )و",
    "＼(＾▽＾)／",
    "(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧",
    "٩(๑❛ᴗ❛๑)۶",
    "(　ﾟдﾟ)",
    "(⊙ω⊙)",
    "(゜ロ゜)",
    "w(°ｏ°)w",
    "ヽ((◎д◎))ゝ",
    "(๑•̀ω•́)ノ",
    "୧(๑•̀⌄•́๑)૭",
    "ヽ(・∀・)ﾉ",
    "(ﾉ∀`)ﾉ",
    "(°ロ°)！",
    "(ʘᗩʘ')",
    "(ﾉﾟ0ﾟ)ﾉ",
    "Σ(°△°|||)",
    "(°ー°〃)",
    "(･o･;)",
    "(・o・)",
    "(゜o゜;",
    "＼(°o°)／",
    "☜(ﾟヮﾟ☜)",
    "♪┏(・o･)┛♪",
    "ヽ(⌐■_■)ノ♪",
    "(っ´▽｀)っ",
    "( ^-^)ノ∠※。.:*:・'°☆",
    "( •_•)>⌐■-■",
    "(⌐■_■)",
    "(￣ー￣)ｂ",
    "(σ･ω･)σ",
  },
}


-- ---------- 在线词库读取 ----------
local function splitLines(s)
  local out = {}
  for line in (s .. "\n"):gmatch("([^\n]*)\n") do out[#out + 1] = line end
  return out
end

local function remoteCats()
  local cats = host.config.get("k_cats")
  if cats == nil or cats == "" then return nil end
  local out = {}
  for c in cats:gmatch("[^,]+") do out[#out + 1] = c end
  if #out == 0 then return nil end
  return out
end

function plugin.getCategories()
  return remoteCats() or ORDER
end

function plugin.getEmojis(query)
  local cat = nil
  if type(query) == "table" then cat = query.category end
  if cat == nil or cat == "" then cat = (remoteCats() or ORDER)[1] end
  local items = nil
  local stored = host.config.get("kc:" .. cat)
  if stored ~= nil and stored ~= "" then
    items = splitLines(stored)
  else
    items = BUILTIN[cat] or {}
  end
  local topK = 100
  if type(query) == "table" and type(query.topK) == "number" and query.topK > 0 then topK = query.topK end
  local out = {}
  for i, face in ipairs(items) do
    if i > topK then break end
    out[#out + 1] = { id = "k" .. tostring(i) .. "_" .. cat, text = face, insertText = face }
  end
  return out
end

-- ---------- 设置与在线更新 ----------
local function currentDictUrl()
  local u = host.config.get("dictUrl")
  if u == nil or u == "" then return DEFAULT_DICT_URL end
  return u
end

function plugin.getSettingsSchema()
  local u = host.config.get("dictUrl")
  if u == nil or u == "" then host.config.set("dictUrl", DEFAULT_DICT_URL) end
  local ver = host.config.get("dictVer") or ""
  local meta = host.config.get("dictMeta") or ""
  local cnt = meta:match(":(%d+)$") or ""
  local verLabel = "在线词库地址（TSV）"
  if ver ~= "" then
    verLabel = verLabel .. "｜当前词库 " .. ver .. (cnt ~= "" and (" · " .. cnt .. " 条") or "")
  end
  verLabel = verLabel .. "｜更新后请在插件页关闭再打开本插件，表情面板才会刷新"
  return {
    { type = "text", key = "dictUrl", label = verLabel,
      defaultValue = DEFAULT_DICT_URL, placeholder = DEFAULT_DICT_URL },
    { type = "button", key = "updateDict", label = "更新在线词库" },
  }
end

-- 解析 panel.tsv：成功返回 cats 数组、byCat 表、条数、版本；失败返回 nil
local function parsePanel(text)
  if text == nil or #text < 100 then return nil end
  local expectStr, verStr, rest = text:match("^#kp1\t(%d+)\t([^\n]*)\n(.*)$")
  if not expectStr then return nil end
  local expect = tonumber(expectStr)
  local version = (verStr or ""):match("v[%d%.]+") or ""
  local cats, byCat, count = {}, {}, 0
  for line in (rest .. "\n"):gmatch("([^\n]*)\n") do
    if line ~= "" then
      local cat, face = line:match("^([^\t]+)\t(.+)$")
      if not cat or not face then return nil end
      if not byCat[cat] then byCat[cat] = {}; cats[#cats + 1] = cat end
      local lst = byCat[cat]
      lst[#lst + 1] = face
      count = count + 1
    end
  end
  if count < 300 or count ~= expect then return nil end
  return cats, byCat, count, version
end

function plugin.updateDict()
  local urls = { currentDictUrl(), FALLBACK_DICT_URL }
  local lastErr = "未知错误"
  for _, url in ipairs(urls) do
    local resp, err = host.http.request("GET", url, {}, nil, 15000)
    if resp and resp.status == 200 and resp.text then
      local cats, byCat, count, version = parsePanel(resp.text)
      if cats and version ~= "" and version == (host.config.get("dictVer") or "") then
        return nil -- 版本未变：已是最新
      end
      if cats then
        local oldCats = host.config.get("k_cats") or ""
        for _, cat in ipairs(cats) do
          host.config.set("kc:" .. cat, table.concat(byCat[cat], "\n"))
        end
        local newSet = {}
        for _, cat in ipairs(cats) do newSet[cat] = true end
        for cat in oldCats:gmatch("[^,]+") do
          if not newSet[cat] then host.config.remove("kc:" .. cat) end
        end
        host.config.set("k_cats", table.concat(cats, ","))
        host.config.set("dictMeta", "kp1:" .. count)
        host.config.set("dictVer", version or "")
        return nil
      end
      lastErr = "词库格式校验未通过"
    else
      lastErr = err or (resp and ("HTTP " .. tostring(resp.status))) or "网络请求失败"
    end
  end
  return "更新失败（旧词库已保留）：" .. tostring(lastErr)
end

return plugin
