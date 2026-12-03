-- hub step 2  00_core#2  (e107_91.lua line 591, 3027 chars)
S("00_core#2", function() local P = { };
    pcall(function() local F = D[34];
      for b, r in next, F.Assets.Directory, nil do
      b = type(r) == "table" and r.Rarity;
      r = b and tonumber(b.RarityNumber or b.Rank);
        if r then
        P[r] = P[r] or tostring(b.DisplayName or b._id or r);
      end;
    end;
  end);
    if not(next(P)) then
      for F, b in ipairs(w) do
      P[F] = b;
    end;
  end;
  local F = D[20];
  F.AREAS = { "Forest", "Desert", "Snow", "Lake", "Jungle", "Volcano", "Prehistoric", "Stormlands", "Cosmic", "Abyss Ocean", "Cherry Blossom", "Light Dark", "Titan Temple", "Enchanted Forest", "Alien", "Tundra" };
  local b = D[20];
    b.allAreas = function(b) local r = D[20];
      for Iu, Iu in ipairs(r.AREAS) do
        if Iu ~= "Alien" then
          if Iu ~= "Stormlands" then
            if Iu ~= "Tundra" then
              if not(table.find(b, Iu)) then
              return false;
            end;
          end;
        end;
      end;
    end;
    return true;
  end;
  local b, r, Iu = D[20], D[20], D[20];
  b.RANY = { "Any" };
  r.RNUM = { };
  Iu.RIDX = { };
  F = #w + 2;
    for Lu = 1, F, 1 do
      if P[Lu] then
      Iu, b = D[20];
      b, Iu.RANY[#D[20].RANY + 1] = D[20], P[Lu];
      local b, Iu = D[20];
      Iu, b.RNUM[#D[20].RNUM + 1] = D[20], Lu .. " - " .. P[Lu];
      r = D[20];
      r.RIDX[P[Lu]] = Lu;
      Iu = D[20];
      Iu.RIDX[Lu .. " - " .. P[Lu]] = Lu;
    end;
  end;
  local P;
  local b = D[20];
    b.eggList = function() if P then
    local b = P;
    return b;
  end;
  local b, r = { }, { };
    pcall(function() local Iu = D[34];
      for Lu, uu in next, Iu.Assets.Directory, nil do
      local Iu = type(uu) == "table" and uu.Rarity;
      local ju = Iu and tonumber(Iu.RarityNumber or Iu.Rank);
        if ju then
        b[#b + 1] = { n = tostring(uu.DisplayName or Lu), r = ju, rn = tostring(Iu.DisplayName or Iu._id or ju), c = tostring(Lu) };
      end;
    end;
  end);
    table.sort(b, function(Iu, Lu) return Iu.r > Lu.r or Iu.r == Lu.r and Iu.n < Lu.n;
  end);
  P = { };
    for Iu, Lu in ipairs(b) do
    Iu = Lu.n .. " [" .. Lu.rn .. "]";
    Iu = if r[Iu] then
    Iu .. " (" .. Lu.c .. ")"
    else
    Iu;
    r[Iu] = true;
    Lu = P;
    Lu[#Lu + 1] = Iu;
  end;
  r = P;
  return r;
end;
F = D[20];
  F.nostat = { Set = function()
  end, Icon = function()
end
};
local P = D[20];
  P.minRar = function(P) local F = D[20];
  local b = F.RIDX[tostring(P)];
    if not(b) then
    return nil;
  end;
  F = { };
    for P = b, 12, 1 do
    F[P] = true;
  end;
  return F;
end;
local P = D[20];
  P.maxRar = function(P) local F = D[20];
  local b = F.RIDX[tostring(P)];
    if not(b) then
    return nil;
  end;
  F = { };
    for P = 1, b, 1 do
    F[P] = true;
  end;
  return F;
end;
local P = D[20];
  P.names = function(P) local F;
    for b, b in ipairs(type(P) == "table" and P or { }) do
    F = F or { };
    F[tostring(b):gsub(" %(.-%)$", ""):gsub(" %[[^%]]*%]$", "")] = true;
  end;
  return F;
end;
end)
