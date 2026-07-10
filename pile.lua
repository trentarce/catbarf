Pile = Object:extend()

function Pile:new()
  self.cards = {}
end

function Pile:drawCard(drawPile)
    table.insert(self.cards, table.remove(drawPile.cards, love.math.random(#drawPile.cards)))
end