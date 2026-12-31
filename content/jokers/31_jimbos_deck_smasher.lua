SMODS.Joker {
    key = "31_jimbos_deck_smasher",
    atlas = "placeholder_mashup",
    pos = { x = 0, y = 0 },
    attributes = { "destroy_card", "xchips" },
    rarity = 1,
    cost = 5,
    config = { extra = { xchips = 0 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xchips } }
    end,
    calculate = function(self, card, context)
        if G.GAME.current_round.hands_played ~= 0 or #(context.scoring_hand or {}) ~= 5 then return end
        if context.joker_main then
            return { xchips = card.ability.extra.xchips }
        end
        if context.individual and context.cardarea == G.play and not context.blueprint
            and context.other_card == context.scoring_hand[3] then
            local middle = context.other_card
            if middle and not middle.getting_sliced then
                SMODS.destroy_cards({ middle })
                card_eval_status_text(card, 'extra', nil, nil, nil, { message = localize("k_mshp_jimbos_deck_smasher_message"), colour = G.C.RED })
            end
        end
    end,
}
