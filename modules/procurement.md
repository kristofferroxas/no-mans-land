# Module: procurement

**Switch on when** he has a house, ship or business that needs regular buying.

- **A buyer** (an NPC named in play) works from a card in `dm/agents/` and a sheet `state/procurement.md` of what is needed, each line open or closed.
- **A ceiling**: the buyer closes alone up to an agreed sum (first campaign: 75 marks); above it, or anything odd, comes to him in the story.
- Weekly (and at each world turn) spawn the buyer agent: it reads `state/books.md` first, rolls what each open line turned up, closes what is inside the ceiling, writes every coin to the books last, and reports as the buyer would, short.
- The buyer does not lie to a seller and does not buy what has not been looked at by someone who knows the thing.
