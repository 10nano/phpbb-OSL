# OSL – Online Shooting League

A phpBB 3.3.x extension (`tennano/osl`) that manages shooting leagues within forum topics. Each league supports multiple independent disciplines, with separate result submissions and monthly standings.

## Database structure

A **single consolidated migration** (`migrations/v10x/m1_initial_schema.php`) creates four tables with the phpBB table prefix:

- `osl_leagues`: league configuration, calendar rounds, extension days, group visibility, and reply instructions (including their enabled state);
- `osl_competitions`: discipline names, display order, and JSON scoring-field definitions;
- `osl_results`: result submission, post, participant, shooting date, score values and totals, per-series 10X counts (`x_scores_data`) and total 10X (`total_x`);
- `osl_forum_creators`: initially empty per-forum league-creation assignments.

The migration creates all unique and supporting indexes, including uniqueness constraints `(post_id, competition_id)` and `(league_id, competition_id, user_id, round_index)`. It **does not** add the obsolete global `u_create_shooting_league` permission.

The optional Group feature uses `osl_leagues.groups_enabled` (JSON-encoded Boolean) and `osl_results.shooter_group`; standings are never separated by group. This consolidated migration is for **fresh installs**, not upgrades from previously deployed OSL migrations.

