SMODS.Joker {
    key = "85_disappearing_joker",
    atlas = "placeholder_mashup",
    pos = { x = 6, y = 5 },
    rarity = 2,
    cost = 6,

    config = { extra = { hidden = false, mult = 5, xmult = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.xmult } }
    end,

    load = function(self, card, card_table, other_card)
        card.states.visible = not card.ability.extra.hidden
    end,

    calculate = function(self, card, context)
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint then
            extra.hidden = false
            card.states.visible = true
            return
        end
        if extra.hidden then return end

        if context.before and G.GAME.current_round.hands_played > 0 then
            extra.hidden = true
            card.states.visible = false
            return
        end
        if context.joker_main and G.GAME.current_round.hands_played == 0 then
            return { mult = extra.mult, xmult = extra.xmult }
        end
        if context.after and not context.blueprint and G.GAME.current_round.hands_played == 0 then
            extra.hidden = true
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    if card.states then card.states.visible = false end
                    return true
                end,
            }))
        end
    end,
}
