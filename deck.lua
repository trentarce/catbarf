Deck = Pile:extend()

function Deck:new(user)
  Deck.super.new(self)
  
  for i,s in ipairs({"club","diamond","heart","spade"}) do
    for r=1, 13 do
      --exclude the 2 of clubs
      if user and r == 2 and s == "club" then
        goto continue
      else
        table.insert(self.cards, Card(s, r))
      end
      
      ::continue::
    end
  end
end