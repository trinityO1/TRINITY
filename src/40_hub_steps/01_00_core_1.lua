-- hub step 1  00_core#1  (e107_91.lua line 492, 1184 chars)
S("00_core#1", function() local O, B, _ = { }, { }, { };
    for Z, P in next, i, nil do
    B[P] = Z;
  end;
    for Z, P in ipairs(w) do
    _[P] = Z;
  end;
    local function Z(P) if O[P] == nil then
    local F = X:FindFirstChild("Assets") and X.Assets:FindFirstChild("UI") and X.Assets.UI:FindFirstChild("RarityGradients");
    local b = F and(F:FindFirstChild(P));
    O[P] = b and(b:IsA("UIGradient") and b or b:FindFirstChild("RarityGradient") or b:FindFirstChildWhichIsA("UIGradient", true)) or false;
  end;
  return O[P] or nil;
end;
  function M.OptStyle(O, P) local F = tostring(O):gsub("^%d+ %- ", ""):gsub("%s*%b()$", "");
  P = tostring(P or ""):lower();
    if P:find("zone") then
    return;
    elseif P:find("area") then
    return;
    elseif P:find("spot") then
    return;
    elseif P:find("snowflake") then
    return;
  end;
    if _[F] then
    return { grad = Z(F), col = c[_[F]] };
  end;
  local c, _ = B[F];
    if c then
    F = D[22];
    _ =(F("Mut", "Get", c));
    else
    _ = c;
  end;
  O = type(_) == "table" and(_.IconAssetId and "rbxassetid://" .. tostring(_.IconAssetId) or _.EggIcon);
    if O then
    return { img = O };
  end;
end;
end)
