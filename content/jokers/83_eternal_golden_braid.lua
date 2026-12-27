SMODS.Joker {
    key = "83_eternal_golden_braid",
    atlas = "placeholder_mashup",
    pos = { x = 4, y = 5 },
    attributes = { "mult", "chips", "enhancements" },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { },
    enhancement_gate = 'm_gold',

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if SMODS.get_enhancements(context.other_card)["m_gold"] == true then
                return {
                    chips = G.GAME.hands['Three of a Kind'].chips,
                    mult = G.GAME.hands['Three of a Kind'].mult
                }
            end
        end
    end
}
