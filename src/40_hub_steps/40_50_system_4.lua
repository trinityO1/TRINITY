-- hub step 40  50_system#4  (e107_91.lua line 24516, 625 chars)
S("50_system#4", function() local L = {["Target Areas"] = 1,["Target Specific Eggs"] = 1,["Place Rarities"] = 1,["Place Specific Eggs"] = 1,["Hatch Specific Eggs"] = 1,["Blacklist Sell Pets"] = 1,["Blacklist Sell Eggs"] = 1,["Specific Species to Fuse"] = 1,["Favorite Mutations"] = 1,["Always Favorite Species"] = 1,["Catch Butterflies"] = 1,["Mutate Target Eggs"] = 1,["ESP Show Info"] = 1,["ESP Player Info"] = 1,["Webhook Eggs"] = 1,["HUD Items"] = 1 };
    for j, j in ipairs(M.Opts) do
      if j.Multi then
        if L[j.Name] then
        j.Empty = "All";
        j:Set(j.Value, true);
      end;
    end;
  end;
end)
