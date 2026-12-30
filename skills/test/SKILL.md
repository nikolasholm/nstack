---
name: test
description: Clicks through a feature in the local app in Aside, checks that it really worked, and leaves the key view open for the user to try by hand. Invoke explicitly with /test.
disable-model-invocation: true
---

# /test

The user wants to know the feature works, and to look at it without clicking their way there. Keep it quick: one pass through the feature, not every variant.

1. **What to test.** The feature named in the request. If none is named, the change made in this chat, or else the current branch against its base. Read the code to learn where a user starts, what they click and what should be saved.
2. **Local only.** Use the dev server that is already running, or start it with the project's own command. Aside is the user's signed-in browser with their real accounts, so never open the production app. Check which database the local app writes to. If it is production, click through without saving anything and say so.
3. **Drive it with Aside.** Follow the `aside-browser` skill and use `aside repl`, which gives direct control of the tab, the console and screenshots. Work in a background tab so the user's window is not taken over while they work. Use the login already in the browser or a test user from the project's notes. If neither gets in, hand the tab to the user for the login.
4. **Click it through.** Take the main path the way a user would, starting from the navigation and not from a typed address, so a missing link shows. Then the one wrong input a user is most likely to give.
5. **Check the result, not the screen.** A success message proves nothing. After each save, reload the page and look up the row in the database. Read the console for errors and check for failed requests.
6. **Fix and rerun.** Something broken in the feature under test gets diagnosed, fixed and clicked through again. A problem elsewhere goes in the report.
7. **Leave it open.** End on the one view the user most wants to see, holding the data the test created, and bring that tab to the front. Close the other tabs you opened. Leave the dev server running.

Asked only to show it, skip steps 4 to 6: get to the view in a state worth looking at and bring it to the front.

Report: works or not first. Then what was clicked and what was checked, what was fixed, what could not be checked, and which view is open with what test data in it.
