function fish_greeting
  set DIR_COLORSCRIPTS "$HOME/.local/share/colourscripts"
  bash "$DIR_COLORSCRIPTS/$(basename (random choice $(ls $DIR_COLORSCRIPTS)))"
end
