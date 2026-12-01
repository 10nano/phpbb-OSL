## OSL install


# OSL – Online Shooting League

A phpBB 3.3.x extension (`tennano/osl`) that manages shooting leagues within forum topics. Each league supports multiple independent disciplines, with separate result submissions and monthly standings.

## Installation and updates (XAMPP)

1. If OSL is already installed and running, **do not delete its data or database tables**. Back up the extension directory and database before replacing any files.
2. Close any open forum editing sessions and back up `ext/tennano/osl`.
3. Copy `tennano/osl/` from the installation archive into `C:\xampp\htdocs\<your-forum-directory>\ext\tennano\osl\`, preserving the directory structure and overwriting the existing files as needed. Alternatively, extract `tennano/` directly into the forum's `ext/` directory.
4. For a fresh installation, open the phpBB Administration Control Panel (ACP), go to **Customise → Manage extensions**, and enable **Online Shooting League**. If updating an enabled installation, follow the update procedure under *Forum-specific league creation permissions* below when migrations are pending.
5. Clear phpBB's cache in the ACP (**General → Purge the cache**). If an old compiled template prevents access to the ACP, clear the generated phpBB cache files manually, preserving `index.htm` and `.htaccess`.

**Note:** The calendar-month update changes round boundaries. If you have test leagues with results recorded under the old mid-month boundaries, back up your data and recreate those test leagues before checking new standings; the old results retain their original `round_index` values and are not automatically reassigned. No database tables or records are deleted by this update. The optional Group column can be enabled when creating a new league; this setting is locked for existing leagues once results have been recorded.

