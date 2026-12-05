---
title: "User Guide"
subtitle: "HarmonyMentor AI for learners and administrators"
doc_id: HM-UG-01
version: 1.0
date: 30/11/2026
---

# 1. About this guide

HarmonyMentor AI helps you learn music theory in a loop: **Learn, Practise, Diagnose, Review, Apply**. Every answer you give is checked by a fixed set of music-theory rules (the Music Engine), so the app can tell you not only that an answer is wrong but **where** it is wrong. An AI Tutor can answer questions with references to the lessons.

This guide has two parts: Part A for learners (sections 3 to 9) and Part B for administrators (section 10). Each screenshot is shown twice, in the light theme (left) and the dark theme (right). The interface language is Vietnamese; button names are written here as *English name* ("original label").

# 2. Getting started

## 2.1 Open the application

1. Start the system as described in the Installation Guide.
2. Open **http://localhost:5173** in Chrome, Edge or Firefox.
3. Use the moon icon in the top bar to switch between the light and dark theme. The app remembers your choice.

| ![](ug_img/01_home_light.png){width=7.9cm} | ![](ug_img/01_home_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 1. Home page*


## 2.2 Create an account

1. Click **Register** ("Đăng ký") in the top right.
2. Type a **display name**, your **e-mail** and a **password**. The rules (at least 8 characters, one letter, one digit) show as you type; click **Show** ("Hiện") to check what you typed.
3. Click **Create account** ("Tạo tài khoản").
4. A verification e-mail is sent. In the demo setup it arrives in Mailpit at http://localhost:8025. Click the link in it to verify your address. You can keep learning before you verify.

| ![](ug_img/03_register_light.png){width=7.9cm} | ![](ug_img/03_register_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 2. Registration form*


## 2.3 Log in, forgot password

1. Click **Log in** ("Đăng nhập"), enter e-mail and password. Tick **remember me** to stay signed in for 7 days on this computer.
2. If you forgot the password, click **Forgot password?** ("Quên mật khẩu?"), enter your e-mail and click **Send reset link**. For safety the page shows the same message whether or not the e-mail has an account. Open the link in the e-mail, choose a new password; older sessions are signed out.
3. After 5 wrong passwords within 15 minutes the account is locked for about 15 minutes. Wait, then try again.

| ![](ug_img/02_login_light.png){width=7.9cm} | ![](ug_img/02_login_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 3. Log in*

| ![](ug_img/04_forgot_password_light.png){width=7.9cm} | ![](ug_img/04_forgot_password_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 4. Forgot password*


# 3. Placement test and dashboard

## 3.1 First login: placement test

A new learner is asked: *"Have you studied music theory?"*

1. Choose **Not yet, start from Lesson 1** ("Chưa học, bắt đầu từ Bài 1") to go straight to the first lesson, or
2. Choose **Know a little, take 12 questions** ("Đã biết một ít, làm 12 câu"). Skills you answer correctly start at a mastery of 0.65, so the app does not repeat what you already know.

| ![](ug_img/05_placement_light.png){width=7.9cm} | ![](ug_img/05_placement_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 5. Placement choice*


## 3.2 Dashboard

After login you see the **Overview** ("Tổng quan"):

- the lesson you are studying, with **Continue** ("Học tiếp");
- **What next?** ("Gợi ý cho bạn"): lessons *to learn next* and lessons *to review*, each with a short reason, for example that you have reached 0.60 in a skill the lesson needs.

Use the left menu to move: Overview, Learn, Practice, Skill quiz, Progress, Compose. Administrators also see **Admin**.

| ![](ug_img/06_dashboard_light.png){width=7.9cm} | ![](ug_img/06_dashboard_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 6. Dashboard with recommendations*


# 4. Learning a lesson

1. Open **Learn** ("Học"). Lessons are grouped by module with a status label: *Completed*, *In progress*, or *Learn Lesson N first* when a prerequisite is missing.
2. Click **Learn now** ("Học ngay") on a lesson.

| ![](ug_img/07_learn_list_light.png){width=7.9cm} | ![](ug_img/07_learn_list_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 7. Learning path*


## 4.1 Step by step

1. The lesson opens in **Step by step** ("Từng bước") mode. Read the short text and click **Next step** ("Bước tiếp"). **Whole lesson** ("Xem cả bài") shows everything on one page.
2. Many steps include an **interactive piano** and **staff notation**. Click keys to hear notes; choose the root note and chord type to see and hear the result.
3. Check-yourself questions appear inside the lesson. Type notes separated by spaces, dashes or commas, for example `D F A`. Flats and sharps can be typed as `Eb`, `F#`.
4. Click **Check** ("Kiểm tra").

| ![](ug_img/09_lesson_piano_notation_light.png){width=7.9cm} | ![](ug_img/09_lesson_piano_notation_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 8. A lesson step with piano and staff*


## 4.2 Reading the feedback

- **Wrong answer** ("Chưa đúng"): the app names the exact problem, for example *a major third was used instead of a minor third (F# should be F)*. Fix the answer and click **Check again** ("Kiểm tra lại"). After two wrong tries the full explanation is shown.
- **Correct answer** ("Chính xác!"): a green message with the explanation. A correct answer after a mistake counts as half a point for mastery; a first-time correct answer counts as one.
- Click **Explain this error** ("Giải thích lỗi này") for a three-level hint: from a small hint to a worked example based on your own answer.

| ![](ug_img/09b_wrong_answer_feedback_light.png){width=7.9cm} | ![](ug_img/09b_wrong_answer_feedback_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 9. Wrong answer with diagnosis*

| ![](ug_img/09c_correct_answer_light.png){width=7.9cm} | ![](ug_img/09c_correct_answer_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 10. Correct answer*


## 4.3 Finish the lesson

When every question has been answered correctly at least once, click **Complete** ("Hoàn thành"). The lesson's review cards are created and are due immediately. If some question is still open, the app says so and does not complete the lesson.

# 5. Practice, quiz and review

## 5.1 Practice

Open **Practice** ("Luyện tập"). Choose a level (Easy, Medium, Hard) and a kind of question (chords, intervals, scales, Roman numerals). Answer by:

1. **Typing** note names ("Gõ tên nốt");
2. **Multiple choice** ("Trắc nghiệm");
3. **Piano keys** ("Bấm piano");
4. **Microphone** ("Đàn bằng micro"): play the note on your instrument. Allow the microphone in the browser when asked. The app detects the pitch; play one note at a time and keep the room quiet.

Click **Check** ("Kiểm tra"), then **Another question** ("Câu khác"). Your tries are listed under *Practice history*.

| ![](ug_img/10_practice_light.png){width=7.9cm} | ![](ug_img/10_practice_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 11. Practice*


## 5.2 Skill quiz

Open **Skill quiz** ("Quiz kỹ năng"), pick a skill and click **Take quiz** ("Làm quiz"). Questions come from the question bank of that skill.

| ![](ug_img/11_quiz_light.png){width=7.9cm} | ![](ug_img/11_quiz_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 12. Skill quiz*


## 5.3 Progress and spaced review

Open **Progress** ("Tiến độ"):

- **Mastery per skill**: *weak* (below 0.60 after at least 5 tries), *ready to continue* (0.60 or more) and *mastered* (0.80 or more).
- **Review cards** that are due. Answer a card: a correct answer moves it to the next box (1, 2, 4, 8, then 16 days); a wrong answer sends it back to box 1.

| ![](ug_img/12_progress_light.png){width=7.9cm} | ![](ug_img/12_progress_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 13. Progress and review cards*


# 6. AI Tutor

1. Click the round chat button at the bottom right. The **AI Tutor** window opens (you can enlarge or shrink it).
2. Type a question, for example *"Which notes are in Cmaj7?"*, and click **Send** ("Gửi"). Do not type your real name, phone number or personal details.
3. The answer cites the lesson it came from, for example [L01], and carries a badge such as *checked by the Music Engine*: every note or chord in the answer was recomputed by the rules, not trusted from the AI.
4. Rate an answer with the stars to help the team improve it.
5. If the AI is switched off, the daily limit is reached or the AI makes a mistake, the Tutor still answers from the lessons and says so. It only talks about music theory and refuses off-topic or unsafe requests.

| ![](ug_img/15_ai_tutor_light.png){width=7.9cm} | ![](ug_img/15_ai_tutor_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 14. AI Tutor*


# 7. Harmony Lab (Compose)

Open **Compose** ("Sáng tác"). Build a chord loop of 4 to 8 bars, choose a style (9 backing styles) and tempo, and press play to hear it with a backing track. A song mode arranges the loop into sections. Projects are saved to your account and can be reopened. The chord suggestions are rule-based and always explained.

| ![](ug_img/13_harmony_lab_light.png){width=7.9cm} | ![](ug_img/13_harmony_lab_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 15. Harmony Lab*


# 8. Profile

Open **Profile** ("Hồ sơ"). You can pick an avatar, change the display name, choose your instrument (piano, guitar, drums) and set a learning goal in your own words; the goal improves the recommendations. Use **Change password** here as well. Click **Save changes** ("Lưu thay đổi").

| ![](ug_img/14_profile_light.png){width=7.9cm} | ![](ug_img/14_profile_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 16. Profile*


# 9. On a phone

The app adapts to narrow screens: the menu becomes a drawer and lessons stack vertically. All features work except that piano keys are smaller.

| ![](ug_img/30_mobile_learn_light.png){width=7.9cm} | ![](ug_img/30_mobile_learn_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 17. Learning path on a 390 px wide screen*


# 10. Part B — Administrator guide

Log in with an administrator account (in the demo: `admin.demo@harmonymentor.dev`). Open **Admin** ("Quản trị") in the left menu. A learner who opens this page sees a 403 message. Your own test answers are marked as test attempts and never change statistics or mastery.

## 10.1 Statistics

The **Statistics** ("Thống kê") tab shows learners, activity in 7 days, accuracy, due cards, a daily chart and a table of skills.

| ![](ug_img/20_admin_home_light.png){width=7.9cm} | ![](ug_img/20_admin_home_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 18. Admin statistics*


## 10.2 Lessons

1. Open the **Lessons** ("Bài học") tab.
2. Use **New lesson** to create a lesson; use the row buttons to edit, hide or show, reorder or delete (a deleted lesson is only hidden and can be restored; learners' history is kept).
3. Open a lesson to edit its blocks. Saving creates a **draft**; click **Publish** to show it to learners. The history of each block can be opened and restored.
4. Add practice questions from a template: choose a template, preview the generated question and save. The Music Engine writes the explanation for you. Published question versions never change; editing creates a new version.
5. Add chord, scale or **audio examples** (audio up to 5 MB, with source and licence).
6. Edit the review cards (flashcards) of the lesson.
7. Use the **Advanced** section for skills, prerequisites (loops are blocked) and reference sources, and for importing content from a YAML or JSON file.

| ![](ug_img/21_admin_lessons_light.png){width=7.9cm} | ![](ug_img/21_admin_lessons_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 19. Admin lessons*


## 10.3 AI lesson drafts

1. Open the **AI drafting** ("AI soạn bài") tab. The status line tells whether AI is on; the **AI switch** turns Gemini calls on or off for the whole system. The API key is never stored in the web page.
2. Upload a PDF, DOCX or text file, or paste text. Enter the source and tick the consent box: the content will be sent to Google Gemini.
3. The system first checks that the document is about music theory and skips unreadable pages. Click **Summarise** or **Make draft**. Long documents run as a background job that pauses at the daily limit and continues later.
4. Open the draft, read the Music Engine flags, edit the text and questions, and click **Publish**. Nothing is shown to learners until you publish.
5. The **AI quality** table shows the quality of AI drafting for each version of the prompt.

| ![](ug_img/22_admin_ai_drafting_light.png){width=7.9cm} | ![](ug_img/22_admin_ai_drafting_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 20. AI drafting*


## 10.4 Users and audit log

The **Users** ("Người dùng") tab lists accounts with last activity. Use **Lock** ("Khóa") or **Unlock** to block or allow login. Every administrator action is written to the audit log.

| ![](ug_img/23_admin_users_light.png){width=7.9cm} | ![](ug_img/23_admin_users_dark.png){width=7.9cm} |
|:--:|:--:|
| Light theme | Dark theme |

*Figure 21. Admin users*


# 11. Troubleshooting

| Problem | What to do |
|:--|:--|
| I cannot log in | Check e-mail and password; use **Forgot password?**. After 5 wrong tries wait about 15 minutes. |
| I did not get the e-mail | In the demo, open Mailpit at http://localhost:8025. Check the address you typed. |
| The piano makes no sound | Click once on the page (browsers block sound until you interact), raise the volume, and check the speaker. |
| Microphone does not respond | Allow the microphone in the address bar; select the right input device in the browser; play one clear note. |
| "Lesson locked" label | A prerequisite lesson is not finished. Complete the earlier lesson first. |
| I cannot complete a lesson | Some question has not been answered correctly yet; scroll to find it. |
| AI Tutor says AI is off or busy | Expected when AI is switched off or the daily limit is reached. The Tutor still answers from the lessons. |
| A page shows 403 | Only administrators can open /admin. |
| The page looks broken after an update | Press Ctrl+F5 to reload without cache. |

# 12. Frequently asked questions

**Why does the app mark `D#` wrong when the question asks for `Eb`?** Note names matter: D# and Eb sound the same but belong to different keys. Strict-spelling questions check the name; other questions accept either.

**Why do I get 0.5 point when I answer correctly after a mistake?** Mastery rewards getting it right the first time more than after a hint or a retry.

**Can the AI be wrong?** It can, which is why every note, interval and chord in an answer is recomputed by the Music Engine; if something cannot be verified, the answer says so or falls back to the lesson text.

**Does the app send my data to Google?** Only the question text, recent messages, lesson excerpts and the names of your weak skills are sent, and only when AI is on. Your e-mail, name, password and user id are never sent.

**Can I use it without internet?** Yes for the learning loop. Only the Gemini features need internet.
