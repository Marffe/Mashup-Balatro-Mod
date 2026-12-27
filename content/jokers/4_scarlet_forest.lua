SMODS.Joker {
    key = "4_scarlet_forest",
    attributes = { "modify_card", "enhancements", "suit" },
    rarity = 1, -- Common
    cost = 5,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { extra = { cards = 2, suits = 3 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        return { vars = { card.ability.extra.cards, card.ability.extra.suits } }
    end,
    calculate = function(self, card, context)
        if not context.press_play or context.blueprint or not G.hand or #G.hand.highlighted == 0 then return end

        local highlighted = {}
        for _, c in ipairs(G.hand.highlighted) do highlighted[#highlighted + 1] = c end
        table.sort(highlighted, function(a, b) return a.T.x < b.T.x end)

        local seen, unique_suits, has_wild = {}, 0, false
        for _, c in ipairs(highlighted) do
            if SMODS.has_any_suit(c) then
                has_wild = true
            elseif c.base and c.base.suit and not SMODS.has_no_suit(c) and not seen[c.base.suit] then
                seen[c.base.suit] = true
                unique_suits = unique_suits + 1
            end
        end
        if has_wild then unique_suits = math.max(unique_suits, 4) end
        if unique_suits < card.ability.extra.suits then return end

        local text, _, poker_hands, scoring_hand = G.FUNCS.get_poker_hand_info(highlighted)
        if G.GAME.blind:debuff_hand(highlighted, poker_hands, text, true) then return end

        table.sort(scoring_hand, function(a, b) return a.T.x < b.T.x end)
        local targets = {}
        for i = 1, math.min(card.ability.extra.cards, #scoring_hand) do
            local c = scoring_hand[i]
            if not c.debuff and c.config.center_key == 'c_base' then targets[#targets + 1] = c end
        end
        if #targets == 0 then return end

        -- A lot of code just to make an animation properly work in sequence
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.15,
            func = function()
                local changed = false
                for _, target in ipairs(targets) do
                    if not target.REMOVED and target.config.center_key == 'c_base' then
                        target:juice_up()
                        target:set_ability(G.P_CENTERS.m_mult, nil, false)
                        changed = true
                    end
                end
                if changed then
                    card_eval_status_text(card, 'extra', nil, nil, nil, { message = localize("k_mshp_scarlet_forest_message"), colour = G.C.MULT, } )
                end
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.35, func = function() return true end }))
    end,
}
