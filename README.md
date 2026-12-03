# liwanag_mobprog

Liwanag Milan Nathaniel A.| INF 247 | ACTLAB#2

Rather than hard-coding every widget, I designed the app around reusable widgets and data-driven pages. I used a list of 20 items to build a scrollable list in ListView for the notifications screen. For the Newsfeed page I created 10 different posts with unique texts, dates and number of interactions. I used the same cards layouts but made them either show an image or a placeholder, depending on the posts' data. The Bottom Navigation Bar was enhanced with more items and the title of the app bar was made dynamic. The default name "My App" was replaced by a name inspired from my social media project and a custom dark gothic color scheme was implemented via constants.dart instead of the standard blue one.

A few minor issues were encountered during development. At one point, I typed flutter update rather than flutter upgrade, and so got a command not found message. When changing one of the colours constants, parts of the UI had unexpected colours as I hadn't updated all of them.
