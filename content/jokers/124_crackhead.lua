SMODS.Joker {
    key = "124_crackhead",
    attributes = { "chips", "scaling", "hand_type" },
    atlas = "placeholder_mashup",
    pos = { x = 7, y = 9 },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = true,
    rental_compat = true, -- should be always rental bc he's a crackhead xd
    config = { extra = { chips = 0, gain = 10, loss = 20 } },
    loc_vars = function(self, info_queue, card)
        local extra = card and card.ability and card.ability.extra or self.config.extra
        local chips = tonumber(extra.chips) or 0
        return { vars = { extra.gain, extra.loss, (chips >= 0 and "+" or "") .. chips } }
    end,
    calculate = function(self, card, context)
        local extra = card.ability.extra
        if context.before and not context.blueprint and context.scoring_name then
            local played = G.GAME.hands[context.scoring_name]
            local current = played and played.played or 0
            local most = true
            for name, hand in pairs(G.GAME.hands) do
                if name ~= context.scoring_name and (hand.played or 0) >= current then
                    most = false
                    break
                end
            end
            local delta = most and extra.gain or -extra.loss
            extra.chips = extra.chips + delta
            return { message = localize{ type = 'variable', key = delta >= 0 and 'a_chips' or 'a_chips_minus', vars = { math.abs(delta) } }, colour = G.C.CHIPS, }
        end
        if context.joker_main and extra.chips ~= 0 then
            return { chips = extra.chips }
        end
    end,
}
