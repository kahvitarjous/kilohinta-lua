--- kilohinta: Finnish coffee price-per-kilo helper by Kahvi Tarjous.
-- Compare offers by price per kilo (kilohinta, EUR/kg).
-- @module kilohinta
local M = { _VERSION = "1.0.0" }

local function check_price(price)
  if type(price) ~= "number" or price ~= price
      or price == math.huge or price == -math.huge or price < 0 then
    error("price must be a finite number >= 0", 3)
  end
end

local function check_grams(grams)
  if type(grams) ~= "number" or grams ~= grams
      or grams == math.huge or grams == -math.huge or grams <= 0 then
    error("grams must be a finite number > 0", 3)
  end
end

--- Price per kilo for a pack.
-- @tparam number price pack price in EUR (>= 0)
-- @tparam number grams pack weight in grams (> 0)
-- @treturn number price per kilo in EUR/kg
function M.price_per_kilo(price, grams)
  check_price(price)
  check_grams(grams)
  return price * 1000 / grams
end

--- Rank offers cheapest first by price per kilo.
-- Each offer is a table { name = string, price = number, grams = number }.
-- Returns a new array of copies with a `price_per_kilo` field added;
-- the input table is not modified. Ties break by name.
function M.rank_offers(offers)
  if type(offers) ~= "table" then error("offers must be a table", 2) end
  local ranked = {}
  for i, offer in ipairs(offers) do
    if type(offer) ~= "table" or type(offer.name) ~= "string" then
      error("each offer needs a string name, price and grams", 2)
    end
    ranked[i] = {
      name = offer.name,
      price = offer.price,
      grams = offer.grams,
      price_per_kilo = M.price_per_kilo(offer.price, offer.grams),
    }
  end
  table.sort(ranked, function(a, b)
    if a.price_per_kilo ~= b.price_per_kilo then
      return a.price_per_kilo < b.price_per_kilo
    end
    return a.name < b.name
  end)
  return ranked
end

--- The cheapest offer by price per kilo, or nil for an empty list.
function M.cheapest_offer(offers)
  local ranked = M.rank_offers(offers)
  return ranked[1]
end

--- Format an EUR/kg value the Finnish way, e.g. "12,20 €/kg".
function M.format_eur_per_kilo(value)
  check_price(value)
  return (string.format("%.2f", value):gsub("%.", ",")) .. " €/kg"
end

-- camelCase aliases
M.pricePerKilo = M.price_per_kilo
M.rankOffers = M.rank_offers
M.cheapestOffer = M.cheapest_offer
M.formatEurPerKilo = M.format_eur_per_kilo

return M
