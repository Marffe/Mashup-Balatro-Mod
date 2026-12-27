SMODS.Joker {
    key = "104_exquisite_corpse",
    attributes = { "chips", "mult", "hand_type" },
    atlas = "placeholder_mashup",
    pos = { x = 7, y = 7 },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    config = { },
    loc_vars = function(self, info_queue, card)
        local prev = G.GAME and G.GAME.mshp_last_hand
        return { vars = { prev and localize(prev, 'poker_hands') or localize('k_none') } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local prev = G.GAME.mshp_last_hand
            local hand = prev and G.GAME.hands[prev]
            if hand then
                return { chips = hand.chips, mult = hand.mult }
            end
        end
    end,
}

SMODS.current_mod.calculate = function(self, context)
    if context.after and context.scoring_name then
        G.GAME.mshp_last_hand = context.scoring_name
    end
end
