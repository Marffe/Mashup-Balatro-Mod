SMODS.Joker {
    key = "1_big_stretch",
    attributes = { "generation", "playing_card" },
    rarity = 1, -- Common
    cost = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { extra = { cards = 1 } },
    calculate = function(self, card, context)
        if not context.first_hand_drawn or not G.hand or #G.hand.cards == 0 then return end
        local originals = {}
        for _, c in ipairs(G.hand.cards) do originals[#originals + 1] = c end
        local copier = context.blueprint_card or card
        for i = 1, card.ability.extra.cards do
            local target = pseudorandom_element(originals, pseudoseed("mshp_big_stretch_" .. i))
            if target then
                local copied = SMODS.copy_card(target, { area = G.hand })
                G.E_MANAGER:add_event(Event({
                    func = function()
                        copied:start_materialize()
                        G.hand:sort()
                        card_eval_status_text(copier, 'extra', nil, nil, nil, { message = localize("k_mshp_big_stretch_message"), colour = G.C.GOLD, instant = true, })
                        SMODS.calculate_context({ playing_card_added = true, cards = { copied } })
                        return true
                    end
                }))
            end
        end
    end,
}