SMODS.Joker {
    key = "102_a_crew",
    attributes = { "mult", "joker" },
    atlas = "placeholder_mashup",
    pos = { x = 5, y = 7 },
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    calculate = function(self, card, context)
        if context.other_joker then
            local other = context.other_joker
            local center = other.config.center
            local name = localize({ type = 'name_text', set = center.set, key = center.key })
            local first = name and name:sub(1, 1):upper()
            if first and first >= 'A' and first <= 'M' then
                return {
                    mult = 5,
                    card = other,
                    message_card = other,
                    no_juice = true,
                    func = function()
                        other:juice_up()
                    end,
                }
            end
        end
    end,
}
