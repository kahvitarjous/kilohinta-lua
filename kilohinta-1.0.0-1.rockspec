package = "kilohinta"
version = "1.0.0-1"
source = {
  -- Source: public GitHub repo, tag v1.0.0.
  url = "git+https://github.com/kahvitarjous/kilohinta-lua.git",
  tag = "v1.0.0",
}
description = {
  summary = "Finnish coffee price-per-kilo helper by Kahvi Tarjous",
  detailed = [[
    Compare grocery and coffee offers by price per kilo (kilohinta, EUR/kg):
    price_per_kilo(price, grams), rank_offers, cheapest_offer and Finnish
    EUR/kg formatting, with input validation.
  ]],
  homepage = "https://kahvitarjous.com/kahvin-kilohinta/",
  license = "MIT",
  maintainer = "Kahvi Tarjous <support@kahvitarjous.com>",
}
dependencies = {
  "lua >= 5.1",
}
build = {
  type = "builtin",
  modules = {
    kilohinta = "kilohinta.lua",
  },
}
