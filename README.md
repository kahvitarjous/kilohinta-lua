# kilohinta (Lua)

Finnish coffee price-per-kilo helper by Kahvi Tarjous — compare grocery and coffee offers by price per kilo (kilohinta, EUR/kg).

Pack sizes differ (450 g vs 500 g coffee bags are the classic Finnish
example), so the shelf price alone does not tell you which offer is cheaper.
This small library computes price per kilo (`price * 1000 / grams`),
validates its inputs, ranks offers cheapest first, and formats EUR/kg the
Finnish way (decimal comma).

```lua
local kilohinta = require("kilohinta")

local ranked = kilohinta.rank_offers({
  { name = "Coffee A", price = 6.00, grams = 500 },
  { name = "Coffee B", price = 5.49, grams = 450 },
  { name = "Coffee C", price = 11.00, grams = 1000 },
})
for _, offer in ipairs(ranked) do
  print(offer.name, kilohinta.format_eur_per_kilo(offer.price_per_kilo))
end
-- Coffee C  11,00 €/kg
-- Coffee A  12,00 €/kg
-- Coffee B  12,20 €/kg
```

API: `price_per_kilo(price, grams)` (alias `pricePerKilo`),
`rank_offers(offers)`, `cheapest_offer(offers)`,
`format_eur_per_kilo(value)`. Invalid input (negative price, non-positive
or non-finite grams) raises an error.

Install: prepared for LuaRocks as `kilohinta` 1.0.0 (rockspec included);
until published, copy `kilohinta.lua` onto your `package.path`.
Tests: `lua test/test_kilohinta.lua`.

Live calculator and background (Finnish): [Kahvi Tarjous kilohinta](https://kahvitarjous.com/kahvin-kilohinta/)

Version 1.0.0. Maintainer: Kahvi Tarjous <support@kahvitarjous.com>.
MIT license (see LICENSE).
