# lex-resilience

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`
- **Gem**: `lex-resilience`
- **Version**: 0.1.0
- **Namespace**: `Legion::Extensions::Resilience`

## Purpose

Cognitive resilience and adversity recovery model based on Masten's resilience framework. Automatically detects adversity events from tick results (prediction failures, trust violations, conflict escalation, resource depletion, emotional shock) and tracks recovery progress. Four resilience dimensions (elasticity, robustness, adaptability, growth) are updated via EMA from the adversity tracker's measurements. Classifies the system as brittle, fragile, resilient, or antifragile.

## Gem Info

- **Homepage**: https://github.com/LegionIO/lex-resilience
- **License**: MIT
- **Ruby**: >= 3.4

## File Structure

```
lib/legion/extensions/resilience/
  version.rb
  client.rb
  helpers/
    constants.rb           # ADVERSITY_TYPES, DIMENSIONS, SEVERITY_LEVELS, thresholds, limits
    adversity_tracker.rb   # AdversityTracker — active adversity events, recovery tracking
    resilience_model.rb    # ResilienceModel — EMA-based 4-dimension composite score
  runners/
    resilience.rb          # Runner module
spec/
  helpers/constants_spec.rb
  helpers/adversity_tracker_spec.rb
  helpers/resilience_model_spec.rb
  runners/resilience_spec.rb
  client_spec.rb
```

## Key Constants

From `Helpers::Constants`:
- `ADVERSITY_TYPES = %i[prediction_failure trust_violation conflict_escalation resource_depletion communication_failure goal_failure emotional_shock system_error]`
- `RECOVERY_PHASES = %i[absorbing adapting recovering thriving]`
- `DIMENSIONS = { elasticity: {weight: 0.30}, robustness: {weight: 0.25}, adaptability: {weight: 0.25}, growth: {weight: 0.20} }`
- `SEVERITY_LEVELS = { minor: {impact: 0.1, recovery_ticks: 5}, moderate: {impact: 0.3, recovery_ticks: 15}, major: {impact: 0.5, recovery_ticks: 30}, severe: {impact: 0.8, recovery_ticks: 60}, critical: {impact: 1.0, recovery_ticks: 100} }`
- `RESILIENCE_ALPHA = 0.08`, `FRAGILITY_THRESHOLD = 0.3`, `ANTIFRAGILITY_THRESHOLD = 0.7`
- `GROWTH_TRIGGER = 3` (consecutive recoveries to earn growth bonus)
- `GROWTH_INCREMENT = 0.02`, `MAX_GROWTH_BONUS = 0.3`
- `MAX_ACTIVE_ADVERSITIES = 20`, `MAX_RESILIENCE_HISTORY = 200`

## Runners

| Method | Key Parameters | Returns |
|---|---|---|
| `update_resilience` | `tick_results: {}` | auto-detect adversities, tick recovery, update model — composite score, classification, growth_bonus |
| `register_adversity` | `type:`, `severity:`, `context: {}` | `{ success:, adversity: }` |
| `resilience_status` | — | model dimensions, composite, class, trend + tracker stats |
| `adversity_report` | — | active, by_type, total, worst_health, avg_recovery_speed |
| `dimension_detail` | `dimension:` | `{ name:, value:, config:, trend:, healthy: }` |
| `resilience_stats` | — | full stats: composite, classification, dimensions, growth_bonus, trend, adversity counts |

## Helpers

### `Helpers::AdversityTracker`
Tracks `@active_adversities` (array of event hashes) and `@history`. `register(type:, severity:)` creates event with health = 1 - impact. `tick_recovery` advances each active adversity's recovery counter; moves to resolved when `recovery_ticks` reached. `active_adversities` array. `active_by_type` groups by type. `total_adversities`, `consecutive_recoveries`, `recovery_rate` (resolved / total). `worst_health` = minimum health across active events. `average_recovery_speed` = mean recovery speed.

### `Helpers::ResilienceModel`
Four-dimension EMA model. `dimensions` hash starts at 0.5 each. `update_from_tracker(tracker)` computes signals from tracker metrics and applies EMA with `RESILIENCE_ALPHA`. Elasticity from recovery speed. Robustness from worst_health. Adaptability from recovery_rate. Growth from consecutive_recoveries (growth_bonus increments at `GROWTH_TRIGGER`). `composite_score` = weighted sum of dimensions + growth_bonus contribution. `classification`: `:antifragile` (>= 0.7), `:resilient` (>= 0.5), `:fragile` (>= 0.3), `:brittle`. `trend` = `:strengthening`, `:stable`, or `:weakening` from history.

## Integration Points

- `update_resilience` reads from `tick_results[:prediction_engine]`, `[:trust]`, `[:conflict]`, `[:fatigue]`, `[:emotional_evaluation]` for automatic detection
- `resilience_status` composite_score can gate `lex-governance` intervention thresholds
- `:antifragile` classification can unlock higher autonomy tiers in `lex-consent`
- `adversity_report` feeds `lex-dream`'s contradiction resolution phase
- `register_adversity` can accept events from `lex-extinction` escalation triggers
- Growth bonus mechanism rewards the agent for successfully navigating challenges

## Development Notes

- Adversity detection from tick: prediction error > 0.7, trust violation present, conflict severity >= 3, energy < 0.2, arousal > 0.9
- `RESILIENCE_ALPHA = 0.08` is intentionally slow — resilience builds over many ticks
- `growth_bonus` persists between updates and is capped at `MAX_GROWTH_BONUS = 0.3`
- `trend` requires >= 5 history entries; returns `:insufficient_data` otherwise
- `dimension_trend` also requires 5 entries for per-dimension trend
- All state is in-memory; reset on process restart
