-- hub step 8  14_pred#1  (e107_91.lua line 6708, 5921 chars)
S("14_pred#1", function() local x, ju = { EggState = "Egg", EggRecords = "Rec", Assets = "Assets", FuseKernel = "Fuse", Mutations = "Mut" }, { };
  local fu, pu, Wu = Color3.fromRGB(255, 255, 255), { };
    local lu, Gu, Vu, Ku, hu = D[20], D[20], setmetatable, { __index = function(wu, yu) if yu == "Save" then
    wu = D[34];
    local iu = wu.Save;
      return iu and setmetatable({ Get = function(...) return iu.Peek(...);
    end
    }, { __index = iu });
  end;
  local iu, ku = x[yu];
    if iu then
    wu = D[34];
    ku = wu[x[yu]];
    else
    ku = iu;
  end;
  return ku;
end
};
hu, lu.PS = Vu({ }, Ku), ju;
Gu.GM = hu;
  ju.Seq = function(...) local x, lu = { ... }, { };
    for Gu = 1, #x, 4 do
    lu[#lu + 1] = ColorSequenceKeypoint.new(x[Gu], Color3.fromRGB(x[Gu + 1], x[Gu + 2], x[Gu + 3]));
  end;
  return ColorSequence.new(lu);
end;
ju.NameFont, ju.RarityFont = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold), Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold);
ju.SecretGradient = ju.Seq(0, 255, 255, 255, 0.2, 206, 212, 224, 0.42, 74, 80, 94, 0.58, 42, 46, 56, 0.78, 158, 166, 182, 1, 250, 252, 255);
ju.SecretRotation = 90;
  ju.Paint = function(x, lu) return("<font color=\"%s\">%s</font>"):format(x, lu);
end;
  ju.Bold = function(x) return "<b>" .. tostring(x) .. "</b>";
end;
  ju.Escape = function(x) return(tostring(x):gsub("[<>&]", {["<"] = "&lt;",[">"] = "&gt;",["&"] = "&amp;" }));
end;
local x = ju.Paint("#7A8CC0", "  " .. utf8.char(8226) .. "  ");
  ju.Separator = function() return x;
end;
  ju.FormatRate = function(x) x = tonumber(x) or 0;
  return x >= 1000000000000 and("%.2fT/s"):format(x / 1000000000000) or x >= 1000000000 and("%.2fB/s"):format(x / 1000000000) or x >= 1000000 and("%.2fM/s"):format(x / 1000000) or x >= 1000 and("%.1fK/s"):format(x / 1000) or("%d/s"):format(math.floor(x));
end;
  ju.FormatWeight = function(x) x = tonumber(x) or 0;
  local lu =(x >= 1000 and "%.0f" or "%.2f"):format(x);
  local x, Gu, Vu = lu:match("^(%-?%d+)(%.%d+)$");
  x = x or lu;
    repeat
    x, Vu = x:gsub("^(%-?%d+)(%d%d%d)", "%1,%2");
  until Vu == 0;
  return x ..(Gu or "") .. " Kg";
end;
  ju.FormatClock = function(x) x = math.max(0, math.floor(tonumber(x) or 0));
  return("%02dh %02dm %02ds"):format(x // 3600, x % 3600 // 60, x % 60);
end;
  ju.ScaleFactor = function(x) return x > 5 and(x / 5) ^ 1.2 * 19.637875755794113 or x ^ 1.85;
end;
    ju.MutationMultiplier = function(x) local lu, Gu = pcall(function() local Vu = D[34];
    return Vu.Mut.EarningsFor(type(x) == "table" and x or { });
  end);
  return lu and type(Gu) == "number" and Gu or 1;
end;
local x, lu = { Golden = "#FFD34D", Silver = "#E6EEF7", Sakura = "#FF9ED8", GreatBloom = "#7CFFC4", Boss = "#FF7A7A", Monstrous = "#C08BFF" }, { "#FF6B6B", "#FFB36B", "#FFF06B", "#6BFF8A", "#6BC8FF", "#B96BFF" };
  ju.MutationText = function(Gu) local Vu = { };
    for Ku, hu in ipairs(type(Gu) == "table" and Gu or { }) do
    local Gu = string.upper(i[hu] or hu);
      if hu == "Rainbow" or hu == "Prismatic" then
      local wu = { };
        for yu = 1, #Gu, 1 do
        wu[yu] = ju.Paint(lu[(yu - 1) % 6 + 1], Gu:sub(yu, yu));
      end;
      Vu[Ku] = ju.Bold(table.concat(wu));
      else
      Vu[Ku] = ju.Bold(ju.Paint(x[hu] or "#8FE3FF", ju.Escape(Gu)));
    end;
  end;
  return table.concat(Vu, " ");
end;
  local function x(lu) if type(lu) == "table" then
    if typeof(lu.RarityGradient) == "Instance" then
    return lu.RarityGradient;
  end;
end;
  if Wu == nil then
  local Gu = X:FindFirstChild("Assets");
  local Vu = Gu and(Gu:FindFirstChild("UI"));
  Wu = Vu and Vu:FindFirstChild("RarityGradients") or false;
end;
  if Wu then
    if type(lu) ~= "table" then
    return nil;
  end;
  else
  return nil;
end;
local Gu = Wu;
local Wu = Gu:FindFirstChild(tostring(lu._id or lu.DisplayName or ""));
return Wu and Wu:FindFirstChild("RarityGradient") or nil;
end;
  local function Wu(lu) return lu:lower():gsub("[^%a%d]", "");
end;
  local function lu(Gu, Vu) Vu = Wu(Vu);
    for Ku, hu in pairs(Gu) do
      if type(hu) == "table" then
      local Gu, wu = ipairs, { Ku, hu._id or "", hu.DisplayName or "", type(hu.Egg) == "table" and hu.Egg.ModelName or "" };
        for Ku, Ku in Gu(wu) do
        Ku = tostring(Ku);
          if Ku ~= "" then
            if Wu(Ku) == Vu then
            return hu;
          end;
        end;
      end;
    end;
  end;
end;
  ju.AssetInfo = function(Wu) local Gu = tostring(Wu);
    if pu[Gu] then
    return pu[Gu];
  end;
  Wu = D[34];
  local Vu, Ku = Wu.Assets;
    if Vu then
    Wu = D[34];
    Ku = Wu.Assets.Directory;
    else
    Ku = Vu;
  end;
  Ku = type(Ku) == "table" and Ku or { };
  Wu = Ku[Gu] or lu(Ku, Gu);
  Wu = type(Wu) == "table" and Wu or { };
  Vu = type(Wu.Rarity) == "table" and Wu.Rarity or nil;
  local lu, Ku = Vu and tostring(Vu.DisplayName or Vu._id or "Common") or "Common", Vu and typeof(Vu.Color) == "Color3" and Vu.Color or fu;
  local fu = { Name = tostring(Wu.DisplayName or Gu), Category = Gu, Rarity = lu, Up = lu:upper(), RarityNumber = Vu and tonumber(Vu.RarityNumber or Vu.Rank) or 0, Color = Ku, Hex = "#" .. Ku:ToHex():upper(), Gradient = x(Vu), EarningRate = tonumber(Wu.EarningRate) or 0, Icon = type(Wu.Icon) == "string" and Wu.Icon ~= "" and Wu.Icon or nil };
  pu[Gu] = fu;
  return fu;
end;
  ju.Income = function(x, fu, pu) if type(fu) ~= "number" then
  return 0;
  elseif fu <= 0 then
  return 0;
end;
return math.max(math.round(x.EarningRate * ju.ScaleFactor(fu) * ju.MutationMultiplier(pu)), 1);
end;
  ju.IsShown = function(x) if typeof(x) ~= "Instance" then
  return false;
  elseif not(x:IsDescendantOf(m)) then
  return false;
end;
  while x do
    if x:IsA("GuiObject") then
      if not(x.Visible) then
      return false;
    end;
  end;
    if x:IsA("LayerCollector") then
    return x.Enabled;
  end;
  x = x.Parent;
end;
return false;
end;
end)
