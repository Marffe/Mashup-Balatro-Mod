SMODS.Joker {
    atlas = "placeholder_mashup",
    pos = { x = 6, y = 0 },
    key = "37_rules_card",
    rarity = 3,
    cost = 9,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = {},
    calculate = function(self, card, context)
        if context.initial_scoring_step and not card.ability.extra_scoring and G.hand and #G.hand.cards > 0 then
            if context.poker_hands and next(context.poker_hands['Three of a Kind']) then
                card.ability.extra_scoring = true

                for i = 1, math.min(3, #G.hand.cards) do
                SMODS.score_card(G.hand.cards[i], {
                    cardarea = G.play,
                    full_hand = context.full_hand,
                    scoring_hand = context.scoring_hand,
                    scoring_name = context.scoring_name,
                    poker_hands = context.poker_hands
                })
                end

                card.ability.extra_scoring = nil
            end
        end
    end 
}
