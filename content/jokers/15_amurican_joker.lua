SMODS.Joker {
    key = "15_amurican_joker",
    attributes = { "xmult" },
    atlas = "jokers1",
    pos = { x = 4, y = 1 },
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { extra = { odds = 2, xmult = 1.776 }},
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'amurican_xmult')
        return { vars = { numerator, denominator, tostring(card.ability.extra.xmult) } } -- tostring is a LUA function that converts value in strings
    end,

    calculate = function(self, card, context)
        if context.initial_scoring_step then
            for _, played_card in ipairs(context.scoring_hand) do
                if not played_card.debuff then
                    if SMODS.pseudorandom_probability(card, 'amurican_xmult', 1, card.ability.extra.odds) then
                        SMODS.calculate_effect({
                            xmult = card.ability.extra.xmult,
                            xmult_message = {
                                message = localize({ type = 'variable', key = 'a_xmult', vars = { tostring(card.ability.extra.xmult) } }),
                                colour = G.C.XMULT,
                                Xmult_mod = card.ability.extra.xmult, -- I did this bc the XMult was not giving XMult sound
                            },
                        }, played_card)
                    else
                        SMODS.calculate_effect({
                            message = localize('k_nope_ex'),
                            colour = G.C.SECONDARY_SET.Tarot
                        }, played_card)
                    end
                end
            end
        end
    end
}
