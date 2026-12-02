# OSL – Online Shooting League

A phpBB 3.3.x extension (`tennano/osl`) that manages shooting leagues within forum topics. Each league supports multiple independent disciplines, with separate result submissions and monthly standings.

## Database structure

The initial migration (`migrations/v10x/m1_initial_schema.php`) creates three tables with the phpBB table prefix:

- `osl_leagues`: league configuration and round parameters;
- `osl_competitions`: discipline names, display order, and scoring field definitions;
- `osl_results`: per-discipline result, post, date, scores, and round.

The second migration (`migrations/v10x/m2_forum_creators.php`) adds:

- `osl_forum_creators`: forum-specific permissions to create league topics.

The third migration (`migrations/v10x/m3_inner_tens.php`) extends `osl_results` with `x_scores_data` (per-series 10X counts) and `total_x` (per-start sum), leaving existing scores intact and defaulting old 10X counts to zero.

Unique indexes on `osl_results` enforce `(post_id, competition_id)` and `(league_id, competition_id, user_id, round_index)`.

The optional group feature uses the existing `osl_leagues.groups_enabled` column (a JSON-encoded Boolean for new leagues) and `osl_results.shooter_group`. Older leagues with a non-empty list of predefined groups are interpreted as having the Group column enabled. Rankings are never split by group.

