SMODS.Joker {
    key = "103_z_crew",
    attributes = { "chips", "joker" },
    atlas = "placeholder_mashup",
    pos = { x = 6, y = 7 },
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
            if first and first >= 'N' and first <= 'Z' then
                return {
                    chips = 35,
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
