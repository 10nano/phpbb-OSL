# OSL – Online Shooting League

A phpBB 3.3.x extension (`tennano/osl`) that manages shooting leagues within forum topics. Each league supports multiple independent disciplines, with separate result submissions and monthly standings.

## Group / Club verification checklist

1. Create a league with two disciplines and enable the optional Group column. Confirm that the Group column appears before Nickname in the standings.
2. Submit a result without a group name, then another result in a different discipline. The group field should remain empty and the participant's points must not be split into multiple standings entries.
3. Enter `Club A` on a later submission, save it, and reopen the form. The form and all discipline standings should now display `Club A`.
4. Change the group to `Club B` in a subsequent submission or edit, then clear it. All earlier results for the participant should reflect the latest value.
5. Create a separate league with the Group column disabled. Neither the form field nor the standings column should appear.

## Post-installation verification checklist

1. Create a league with rifle and pistol disciplines with different maximum scores.
2. Submit a reply with only the rifle result; only the rifle standings should gain a new result.
3. Submit another reply with a pistol result for the same month; it should be accepted.
4. Try submitting a second rifle result for the same month, even with a different group; the duplicate should be rejected.
5. In the next month, submit both disciplines in one reply using different dates.
6. Edit a post with two results, deselect one discipline, and verify that the other result remains. The removed discipline should become available for a new submission.
7. Check the standings order, best-round totals, overall totals, averages, number of starts, and tied ranks.
8. Test a series with 10X (including zero, the maximum count, and an out-of-range count), two shooters tied on points but different on 10X, then another discipline with 10X disabled. Confirm that points are not doubled and that an existing result still edits correctly.
9. Verify that league creation is unavailable to all users until a forum-specific grant has been made.

## Testing notes

The PHP files have passed syntax checks; full integration testing of this updated build on phpBB/XAMPP remains necessary. For a new forum installation, perform the integration checks above, including a fresh-install test of all three migrations.

