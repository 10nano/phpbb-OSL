# OSL – Online Shooting League

A phpBB 3.3.x extension (`tennano/osl`) that manages shooting leagues within forum topics. Each league supports multiple independent disciplines, with separate result submissions and monthly standings.

## Creating a league

- When creating a new topic, open the **Shooting League** tab, enable league creation, and enter the title, **start month and year** (YYYY-MM), duration, and number of best starts to count. Each round runs from the first through the last day of its calendar month, including February and leap years. The database stores the first day of the selected month in the existing `start_date` field; no schema migration is needed.
- In **Disciplines**, rename the initial discipline (for example, `Rifle results`) and configure its scoring fields, each with its own permitted range. For paper targets, enable **Count inner tens (10X)** on an individual series. The shot count is **always derived** from **maximum series points / 10**; there is no manual shot-count field. To enable 10X, the maximum must therefore be a positive multiple of 10 (for example, 400 points means 40 shots and permits 0–40 inner tens).
- Each scoring series uses **whole-number points by default**. Select **Decimals** between its maximum score and the 10X option to allow scores and limits in increments of **0.1** (one decimal place). Result-entry arrows then increase or decrease the score by 0.1 instead of 1. This option cannot be changed after results have been recorded for the discipline.
- Use **+ Add discipline** to create additional disciplines (for example, `Pistol results`) with independent scoring fields.
- Select **Show an optional Group / Club column in standings** to add a club/group field to result submissions and a Group column before Nickname in each standings table. If disabled, both the field and column remain hidden. The group is not an additional discipline.
- Write the league rules in the body of the first post.

## Submitting and editing results

- When replying to a league topic, open the **Match Results** tab. Each discipline has a separate checkbox, **its own date**, and its own scoring fields. When the Group column is enabled, one optional **Group / Club** text field appears above the disciplines and is shared by the participant across the league.
- Select and complete only the disciplines for which you want to submit results. Unselected disciplines are not saved. If a series has 10X enabled, enter its independent integer 10X count (0 through the automatically calculated number of shots) immediately after its score. It does not add extra points.
- You can submit results for another discipline in a later reply, even several days later.
- Each participant may have only **one result per discipline and round (the league's monthly period)**, regardless of group or post.
- The submitted club/group name is associated with the participant in that league and is automatically filled in on subsequent submissions. It is optional (up to 100 characters) and can be changed or cleared in a later submission or while editing an existing one. Changes also update the participant's earlier results in the same league without splitting their standings entry.
- Editing a reply allows saved scores to be corrected. Deselecting a discipline while editing removes **only that discipline's result from the edited post**.
- The first post displays a separate standings table for each discipline. Where 10X is enabled, a **Total 10X** column shows the number of inner tens from the best counted starts, and each monthly round has separate **PTS** and **10X** subcolumns. Months without a result show a dash in both cells; a submitted round with zero inner tens shows `0`. Ranking is determined by total points and then total 10X from the best counted starts, followed by total points and total 10X from all starts, the best single result, and then more starts. When equal scores compete for the last counted start, the start with more 10X is selected. Replies containing results show the submitted results for all selected disciplines.
- After a discipline has recorded results, its scoring fields cannot be modified and the discipline cannot be deleted. Its name may still be corrected. League dates and the Group column visibility setting are also locked once results exist. Participants can still update their club/group names.
- A result submission may be sent without typing any additional message text; a written comment remains optional.

## Standings &ndash; scoring

| Priority | Criterion | Higher value wins |
|:--------:|:----------|:------------------|
|1 | Total points from the 8 best starts (8 of 12) | Higher total |
|2 | Total 10X from those 8 best starts | More 10X |
|3 | Total points from all starts | Higher total |
|4 | Total 10X from all starts | More 10X |
|5 | Best single result | Higher score |
|6 | Number of all starts | More starts |

## Forum-specific league creation permissions

**No user may create a league by default after installation**, including administrators and moderators. An administrator may grant or revoke permissions in any forum; a moderator may do so only in forums they moderate. Both may also grant permission to themselves.

1. Open a forum, for example **Silhouette** (`viewforum.php?f=ID`).
2. Select **Manage league creators** next to the forum name. This link is visible only to administrators and moderators authorized for that forum.
3. Enter an existing username (for example, `jurek`) and click **Grant access**. You may enter your own username.
4. That user may then create OSL league topics **only in that forum**, provided they also hold the standard phpBB permission `f_post` to create topics.
5. You may revoke the assignment from the same page at any time.

The `m2_forum_creators` migration creates an initially empty assignments table and removes the obsolete global `u_create_shooting_league` permission, which previously granted league creation rights to administrators and global moderators. The current code contains no administrative or moderator bypass for forum-specific assignments. Existing leagues and results are not changed.

**Updating from an earlier OSL version:** Back up the database and extension directory. Disable OSL in the ACP **without deleting its data**, replace the files, then re-enable the extension so phpBB runs any pending migration. Finally, purge phpBB's cache. Do not edit the previously applied `m1_initial_schema.php` migration or delete league data.

### Extended submission window

League organizers can set **Extension days** (0–7, default 0) when creating a league.
During those calendar days after a round ends, a shooter may choose
**Results for previous month** for each discipline individually. This checkbox
is only displayed while the extension period is active; it disappears afterwards
and reappears during the next round's extension period. The submitted shooting
date must belong to the selected round. One result per shooter, discipline
and round is enforced regardless of when it is submitted. Existing results
can be edited without opening new late submissions. The setting is locked
after results have been recorded. Migration `m4_extension_days` preserves
existing data and defaults old leagues to 0 extra days.


### Exporting complete league standings

The first post of a league provides **PDF** and **CSV** download links beside
the league title. Each download contains all competitions:

- PDF: landscape A3 pages with repeated ranking columns and horizontal month splits;
  supports Polish characters when the server provides Arial or DejaVu Sans.
- CSV: UTF-8 with BOM, semicolon-separated sections for each competition.

Exports use the same ranking service as the on-screen tables and require read
permission to the parent forum. No database migration is needed.

## Optional test clock (test-clock branch only)

The OSL test clock is disabled by default. In ACP, go to **Extensions → OSL → OSL test clock** to enable or disable time simulation and to select a test date and time (Europe/Warsaw). The settings are stored in this forum's phpBB configuration, not in a tracked configuration file.

The simulated time applies only to the submission-window logic in OSL (form display, result submission validation, and the initial default league-year field), and only if the HTTP request originates from `127.0.0.1` or `::1`. All other requests use the actual server time, even when the ACP switch is enabled. The simulator does not alter phpBB post timestamps, the Windows clock, or any other extension. It does not affect export timestamps.

**Install/upgrade:** A new, data-preserving migration registers the ACP module and disabled-by-default settings. Use ACP → Customise → Manage extensions to disable OSL (do **not** delete its data), copy the updated extension files, enable OSL again, and purge phpBB's cache. Installation requires an administrator with the `a_board` permission. Keep this feature in the `test-clock` Git branch, not `main`.

**Warning:** Submissions made during testing still create real records in the local database. Use a separate test forum and database. The clock is intentionally limited to direct localhost requests, and should stay disabled on any publicly accessible installation.

## License

GPL-2.0-only. See `license.txt` for the full license text.

