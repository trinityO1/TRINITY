-- hub step 4  05_swap#1  (e107_91.lua line 1755, 845 chars)
S("05_swap#1", function() local Tu, pu = false, false;
    local function Wu(lu) Tu = false;
      if not(lu) then
      return;
    end;
      local function Gu(Vu) if Vu:IsA("Humanoid") then
        Vu.Died:Once(function() Tu = true;
      end);
    end;
  end;
    for Vu, Vu in ipairs(lu:GetChildren()) do
    Gu(Vu);
  end;
  lu.ChildAdded:Connect(Gu);
end;
local lu = D[1];
Wu(lu.Character);
lu = D[1];
  d(lu.CharacterRemoving, function() pu = not Tu;
end);
lu = D[1];
  d(lu.CharacterAdded, function(Tu) local Gu = D[7];
  Gu();
  Wu(Tu);
  local Tu, Wu, Gu, Vu = D[3], D[3], D[3], pu;
  Tu.gate, Wu.body, Gu.at = Vu, os.clock(), os.clock() + 1;
  pu = false;
end);
lu = D[39];
local Tu = lu:FindFirstChild("RE/RigSync/Refresh");
  if Tu then
    d(Tu.OnClientEvent, function() local Tu = D[3];
    Tu.rig = os.clock();
  end);
end;
end)
