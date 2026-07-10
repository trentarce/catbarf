io.stdout:setvbuf("no")

function love.load()
  --incorporate files
  Object = require "classic"
  require "card"
  require "pile"
  require "deck"
  
  --create decks
  playerDeck = Deck("player")
  computerDeck = Deck("computer")

  --creating hand objects and river tables
  playerHand = Pile()
  computerHand = Pile()
  playerRiver = {}
  computerRiver = {}
  
  --fill hand objects with 4 starting cards
  for i=1,4 do
    playerHand:drawCard(playerDeck)
    computerHand:drawCard(computerDeck)
  end
  
  --fill river tables with 5 pile objects, and then placing 1 starting card in each
  for i=1,5 do
    playerRiver[i] = Pile()
    computerRiver[i] = Pile()
    playerRiver[i]:drawCard(playerDeck)
    computerRiver[i]:drawCard(computerDeck)
  end

  --set initial turn
  turn = "player"
  waitingForKey = true
  keys = {}
end

function checkCard(hand_card, river_card)
  if hand_card.suit ~= river_card.suit
  and (hand_card.rank == river_card.rank - 1 or hand_card.rank == river_card.rank + 1) then 
    return true
  else 
    return false
  end
end

function love.keypressed(key)
  -- clear keys table if there have already been two successful inputs
  if #keys >= 2 then
    keys = {}
  end
  
  -- add allowed inputs into keys table
  if key == "1" or key == "2" or key == "3" or key == "4" or (key == "5" and #keys ==1) then
    table.insert(keys, #keys + 1, key)
  end
end

function love.update()
  local hand_input
  local river_input
  local phase = 1
  
  if turn == "player" then
    if #keys == 2 then
      if checkCard(playerHand.cards[tonumber(keys[1])], playerRiver[tonumber(keys[2])].cards[#playerRiver[tonumber(keys[2])].cards]) then
        table.insert(playerRiver[tonumber(keys[2])].cards, #playerRiver[tonumber(keys[2])].cards + 1, playerHand.cards[tonumber(keys[1])])
        table.remove(playerHand.cards, tonumber(keys[1]))
      end
    end
  end
  
  if keys[1] and keys[2] then
    print(keys[1]..", "..keys[2])
  elseif keys[1] then
    print(keys[1])
  else
    print(nil)
  end
end


function love.draw()
  local output = {}
  
  table.insert(output, 'Player Hand:')
  for i,c in ipairs(playerHand.cards) do
    table.insert(output,i..'. Suit: '..c.suit..', Rank: '..c.rank)
  end
  
  table.insert(output, '')
  table.insert(output, 'Computer Hand:')
  for i,c in ipairs(computerHand.cards) do
    table.insert(output,i..'. Suit: '..c.suit..', Rank: '..c.rank)
  end
  
  table.insert(output, '')
  table.insert(output, 'Player River:')
  for i,p in ipairs(playerRiver) do
    table.insert(output,i..'. Suit: '..p.cards[#p.cards].suit..', Rank: '..p.cards[#p.cards].rank)
  end
  
  table.insert(output, '')
  table.insert(output, 'Computer River:')
  for i,p in ipairs(computerRiver) do
    table.insert(output,i..'. Suit: '..p.cards[#p.cards].suit..', Rank: '..p.cards[#p.cards].rank)
  end
  
  love.graphics.print(table.concat(output, '\n'), 15, 15)
end