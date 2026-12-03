-- hub step 42  finderhud  (e107_91.lua line 24529, 481 chars)
S("finderhud", function() for L, L in ipairs(M.setTab.Sections) do
      if L.Name == "Interface" then
        P(L, "TRINITY Finder HUD", "finderHud", true, function(L) f.ChilliFinderHidden = if L then
        nil
        else
        not L;
          if not(L) then
            if f.ChilliFinderPanelClose then
            pcall(f.ChilliFinderPanelClose);
          end;
        end;
      end, "Show the TRINITY Finder button on the game HUD").Quick = false;
    end;
  end;
end)
