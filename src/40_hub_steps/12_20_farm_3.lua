-- hub step 12  20_farm#3  (e107_91.lua line 7929, 1226 chars)
S("20_farm#3", function() local Tu, fu, Wu = Xu["Keep Eggs"];
  local lu, Gu = { }, D[20];
  local Vu = #Gu.RANY;
    for Ku = Vu, 2, - 1 do
    Gu = nil;
    Gu, lu[#lu + 1] = D[20], D[20].RANY[Ku];
  end;
  Tu:Text("Keep Eggs Info", "Kept eggs are never placed, hatched or sold, in your bag or your pen.");
  Gu = P(Tu, "Keep Matching Eggs", "keepOn", true);
    local function Vu(Ku) local hu, wu = ipairs;
      for yu, iu in hu(Ku) do
      wu = wu or { };
      yu = D[20];
      wu[yu.RIDX[iu] or 0] = true;
    end;
    fu = wu;
    Z();
  end;
  Tu:Dropdown("Keep Rarities", lu, { }, Vu, true, nil, Gu);
    Tu:Slider("Keep Min Value", 0, 0, 0, function(Tu) Wu = Tu > 0 and Tu or nil;
    Z();
  end, "log", nil, nil, Gu);
  local Tu = D[20];
    Tu.protect = function(Tu, lu) Tu = D[25];
      if Tu.keepOn then
        if type(lu) ~= "table" then
        return false;
        elseif not(fu) then
          if not(Wu) then
          return false;
        end;
      end;
      else
      return false;
    end;
    local Gu, Vu, Ku = Y(lu), fu ~= nil;
      if Vu then
      lu = fu;
      Ku = lu[Gu.r] == true;
      else
      Ku = Vu;
    end;
    Tu = Ku or Wu ~= nil and Gu.v >= Wu;
    return Tu;
  end;
end)
