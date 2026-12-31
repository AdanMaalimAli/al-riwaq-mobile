# Tutor screens — specs

Phone frame 390×844. Background #F7F5EF, 16px side padding, white cards with #E8E5DC border and radius 14. Bottom tab bar on tab screens only (Home, Schedule, Students, Chats, More); detail screens push on top with a back arrow and no tab bar.

Canvas with the first three screens drawn: https://claude.ai/artifact/3E3k6WjPRqNQvYDzegMDpy

## Sign in
Built with one-time codes by email only, without the password and "Forgot password?" below: one field and Continue, then the code; "New here? Create an account" opens the sign-up form.

Original design:
- Top half deep green #032F27: gold rounded square logo, "Al-Riwaq / الرواق", tagline "Teach your Markaz from anywhere".
- Bottom sheet #F7F5EF, top radius 24: "Sign in", subtitle; Email or phone; Password with show toggle; "Forgot password?"; primary "Sign in"; divider "or"; outlined "Get a one-time code"; "New tutor? Start your Markaz".

## Owner home
1. Fixed dark green header: initials, Markaz name, titled name, bell.
2. Today, on dark green: date, number of classes, then Done / Live / Later (and Not started, when there are any).
3. "Your Markaz": Students, Tutors, Courses, Classes; unanswered invitations.
4. "Today's classes": every class with its tutor. 5. Attendance over 30 days. 6. Plan: status or trial days, limits used.

## People (owner)
- Pills: Tutors (name, classes, email), Parents (name, children), Invitations (email, role, when it expires or expired). Invite button in the header.
- Tapping a parent opens a sheet: contact details, children with Unlink, "Link a student".
- An invitation's menu: Send again, Revoke (asks first).
- Invite: Tutor / Student / Parent, email, and for a parent an optional child.

## Home
Now drawn like the owner home: the header and next class are on dark green. Original design:
1. Header: avatar initials circle (emerald, gold-light text), "Assalamu alaikum," + "Ustadh Ahmed" (20/700), bell button with red unread dot.
2. Next class card (emerald background, white text): label "NEXT CLASS · IN 25 MIN" in gold-light, "Online" pill; course name 20/700; "4:30 – 5:15 PM · 12 students · <topic>"; two buttons: gold "Start class" → Class detail, outlined "Attendance" → Attendance.
3. Three stat tiles: Classes today, Students, To assess (gold-dark number).
4. "Today's schedule" + "See all" → Schedule. Rows: time (58px column), course + "N students · M min", status chip Done (grey) / Next (emerald on gold-light text) / Later (outlined). Next row has #FBF6E9 background.
5. Quick actions 4-grid: Attendance, Assess, Parents (chats), Whiteboard.

## Schedule
- Title "Schedule", month subtitle, emerald square "+" button (owner only; hide for tutor).
- Week strip: 7 day buttons (Mon–Sun), selected = emerald filled; small dot under days that have sessions.
- "Today · Monday 14 Dec" + "5 classes · 3h 40m".
- Session cards: left time column (time + AM/PM), divider, course name + "Online · 45 min · 12 students". Done sessions: grey; cancelled: struck through too. Next session: 2px emerald border + "IN 25 MIN" pill. Tap → Class detail.

## Class detail
- Back; course + group name; "Today · 4:30–5:15 PM · Online".
- Lesson plan card (today's topic, linked materials).
- Enrolled students preview (avatars + count).
- Actions: Attendance, Assessment, Whiteboard.
- Sticky bottom primary button: "Start class" (SCHEDULED) → "End class" (LIVE).

## Attendance
- Back to class; "Attendance"; "Tajweed Level 2 · Mon 14 Dec".
- Summary chips: Present N, Absent N, Late N (live counts). "Mark all present" link.
- Student rows: initials avatar, name, three 44×44 toggles P / A / L (present = success colours, absent = danger, late = gold).
- Bottom button "Save attendance" → bulk PUT.

## Students
- Title "Students", count "N in your classes"; search field; filter chips by course.
- Rows: avatar, name, course, progress line ("Juz 29 · 64%"), chevron → Student profile.

## Student profile
- Large initials, name, "Hifz — Juz 30 · Joined Mar 2026"; buttons "Message parent", "Call parent".
- Memorisation card: "Juz 30: 31 of 37 surahs" progress bar, current surah.
- Attendance this month (e.g. 92%, 11 of 12).
- Recent assessments (date, title, grade chip). Tutor notes. Parent name + relation.

## New assessment
- Student field, type segmented (Recitation / Memorisation / Written), surah + ayah range picker.
- Criteria rows 1–5: Tajweed rules, Makharij, Fluency, Memorisation accuracy.
- Overall grade chips: Excellent / Good / Needs work. Notes. "Share with parent" switch. Save.

## Chats
- Title "Chats", segmented Parents / Groups (no direct chats with students: see Safeguarding in CLAUDE.md); rows with avatar, name, last message, time, unread badge.

## More
- Profile card (initials, name, Markaz · Tutor). List: My classes, Digital Library, Notifications, Settings, Help & Support. Sign out in danger colour. Owner-only items (Subscription, Reports, Tutors) hidden for tutors.
