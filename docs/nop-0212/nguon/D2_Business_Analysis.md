---
title: "Business Analysis"
subtitle: "Business requirements, functional and non-functional requirements, and traceability"
doc_id: HM-BA-01
version: 1.0
date: 30/11/2026
---

# 1. Purpose and scope

This document analyses the business need behind HarmonyMentor AI and turns it into numbered requirements that can be traced to code and tests. It covers the system as built at commit b5a31b5 (branch phuc-music). Requirements that are not built are listed in section 9 and are not claimed as features. Numbers about the system (tables, routes, tests) are taken from the SOURCES appendix of the Design Review document.

# 2. Business context

## 2.1 Problem

Many students enjoy music but are weak at music theory. They learn from videos, articles or quiz apps that explain concepts but (1) do not show where an answer is wrong, (2) separate theory from practice, and (3) in the case of general chatbots, may state wrong music theory without the learner noticing.

## 2.2 Vision

A web platform in which every answer is graded by deterministic music-theory rules, mastery is tracked per skill, weak skills return for spaced review, the next lesson is recommended with a reason, and an AI Tutor explains with citations whose musical facts are always re-checked by the same rules.

## 2.3 Stakeholders

| Stakeholder | Interest | Influence |
|:--|:--|:--|
| Learners (students beginning music theory) | Clear feedback, a personal path, safe AI help | High (primary users) |
| Administrators / content authors | Edit lessons and questions safely, review AI drafts, see statistics | High |
| Supervisor and faculty (FPT Aptech) | A correct, tested, well documented eProject | High (acceptance) |
| Project group (Phúc, Thắng, Đạt) | Deliverable within the deadline, defendable design | High |
| Google (Gemini service) | Receives prompts without personal data | Low |

## 2.4 Business goals and success measures

| ID | Goal | Measure | Evidence |
|:--|:--|:--|:--|
| G1 | A learner finds out exactly why an answer is wrong | Every graded answer returns an error code and a sentence | MT-07 to MT-09, tests/test_srs_examples.py |
| G2 | Weak skills are practised again at the right time | Cards due immediately after a lesson; boxes 1, 2, 4, 8, 16 days | tests/test_hm012_leitner.py |
| G3 | Each learner sees a personal next step | Three recommendation lists with a reason per lesson | tests/test_ai_gd2_recommend_api.py |
| G4 | AI never states unchecked music facts | Notes and chords in answers verified by the Music Engine; fallback when not | tests/test_ai_gd3_tutor_api.py |
| G5 | The system runs on one command | Six containers start from public images; clean-runner check on 30/11/2026 | Release images workflow |

# 3. Business requirements (BR)

| ID | Business requirement | Priority |
|:--|:--|:--|
| BR-01 | Learners can create an account, prove their e-mail and recover a lost password without help. | Must |
| BR-02 | Learners follow a structured curriculum of lessons with interactive piano and staff notation. | Must |
| BR-03 | Answers are graded objectively and the error is named. | Must |
| BR-04 | The system measures each learner's mastery per skill and recommends next lessons. | Must |
| BR-05 | Learned material is reviewed with spaced repetition. | Must |
| BR-06 | An AI Tutor answers questions with citations and never presents unchecked music facts. | Must |
| BR-07 | The whole learning loop works when the AI is off or unreachable. | Must |
| BR-08 | Administrators manage content and users, and AI-drafted content needs human approval. | Must |
| BR-09 | Personal data is protected; no personal data is sent to the external AI. | Must |
| BR-10 | Learners can apply theory by composing chord loops with backing tracks. | Should |
| BR-11 | Learners can answer practice questions by playing a note into the microphone. | Should |
| BR-12 | The product installs on a Windows computer with one command and can be demonstrated offline from AI. | Must |
| BR-13 | Proactive coaching, AI-generated quizzes and a harmony-assistant chat mode. | Won't (this release) |

Priorities follow MoSCoW: **M**ust, **S**hould, **C**ould, **W**on't. No requirement is rated Could in this release.

# 4. Actors and use cases

| Actor | Main use cases |
|:--|:--|
| Guest | View home page; register; log in; recover password; verify e-mail |
| Learner | Placement test; study a lesson; answer questions; get an error explained; practise (text, choice, piano, microphone); skill quiz; review cards; see progress and recommendations; chat with AI Tutor; compose in Harmony Lab; edit profile and goal |
| Administrator | See statistics; create, edit, hide, reorder, delete lessons; edit blocks, questions, flashcards, skills, sources; upload audio examples; import content; switch AI on or off; upload documents and review AI drafts; lock or unlock users; read the audit log |
| Google Gemini (external) | Receives a prompt without personal data, returns JSON that the system checks |

# 5. Functional requirements (FR)

Priorities use MoSCoW. "Evidence" names an automated test file or a manual case (MT) of the Design Review document, Form 09.

## 5.1 Accounts and security

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-01 | Register with e-mail, password (at least 8 characters, a letter and a digit) and display name. | M | MT-02, MT-03; tests/test_auth.py |
| FR-02 | Log in with e-mail and password; optional "remember me" (7-day rotating refresh cookie, 30-minute access token). | M | frontend/e2e-live/tai-khoan.live.ts |
| FR-03 | Lock login after 5 wrong passwords within 15 minutes per e-mail and IP (HTTP 429 LOGIN_LOCKED). | M | MT-23; tests/test_auth.py |
| FR-04 | Forgot, reset and change password through one-time e-mailed links that expire; the same neutral answer for unknown e-mails; reset ends old sessions. | M | frontend/e2e-live/mat-khau.live.ts |
| FR-05 | Verify the e-mail address through an e-mailed link. | S | frontend/e2e-live/mat-khau.live.ts |
| FR-06 | Personal data is filtered by the user id in the token; another user's resource returns 404; /admin returns 403 for learners. | M | MT-21, MT-22; tests/test_admin_quan_tri.py |

## 5.2 Learning

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-07 | Placement test of 12 questions; correct skills start at mastery 0.65; learners may skip it. | M | MT-04 |
| FR-08 | Lesson path with modules, status and prerequisites; 12 lessons (9 reviewed). | M | MT-05 |
| FR-09 | Lesson view with step-by-step and whole-lesson modes, interactive piano and staff notation (VexFlow) with sound (Tone.js). | M | MT-06 |
| FR-10 | Grade answers with the Music Engine (strict spelling or pitch class), returning correctness, error code, feedback and, after a correct answer or two wrong tries, an explanation. | M | tests/test_srs_examples.py; MT-07 to MT-09 |
| FR-11 | Question versions that were published never change; a superseded version is refused with 409. | M | tests (ADR-006) |
| FR-12 | Complete a lesson only when every active question has been answered correctly; otherwise 409 LESSON_NOT_MASTERED. | M | tests/test_audit_nguoi_moi.py |
| FR-13 | Practice generator (chords, intervals, scales, Roman numerals) with four input methods and history. | M | MT-14 |
| FR-14 | Skill quiz from the question bank. | S | MT-18 |
| FR-15 | Microphone note recognition for practice answers, also with background sound. | S | ADR-032, ADR-039 |

## 5.3 Mastery, review and recommendation

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-16 | Mastery per skill with EMA (alpha 0.3): first-time correct 1, correct after a mistake 0.5, wrong 0; weak below 0.60 after at least 5 tries, ready from 0.60, mastered from 0.80. | M | tests/test_cp2_mastery_ema.py |
| FR-17 | Administrator attempts (is_test) and simulated learners (is_synthetic) never change mastery or statistics. | M | tests/test_cp2_mastery_scope.py |
| FR-18 | Leitner review: 5 boxes of 1, 2, 4, 8, 16 days; cards of a completed lesson are due at once; correct moves up, wrong returns to box 1. | M | MT-12, MT-13; tests/test_hm012_leitner.py |
| FR-19 | Three-tier hybrid recommender (rules, goal embedding, KNN on a 14-dimension mastery vector) returning *continue*, *next* and *review* lists, each lesson with a reason. | M | MT-15; tests/test_ai_gd2_recommend_api.py |
| FR-20 | Learner goal in free text, compared with skills by embedding; off-topic goals are recognised. | S | tests/test_ai_gd2_recommend_api.py |

## 5.4 AI Tutor

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-21 | Chat with intent routing (lesson question, general music, off-topic, help, greeting), a guard against off-topic and prompt-injection messages, and a limit of 20 questions per minute and 30 per day. | M | MT-17; tests/test_ai_gd3_guardrail.py |
| FR-22 | Retrieve lesson passages (Qdrant with local e5 embeddings, keyword fallback) and cite block ids; a citation is kept only if the block was in the retrieved context. | M | tests/test_ai_gd3_tutor_api.py |
| FR-23 | Every note, interval and chord named in an answer is recomputed by the Music Engine; on mismatch retry once, then use the rule-based fallback. The *verified* flag is set by the server. | M | tests/test_ai_gd3_tutor_api.py |
| FR-24 | "Explain this error" in three levels, the third based on the learner's own answer. | S | MT-11 |
| FR-25 | Keep the last 6 messages as memory; rate answers with stars. | S | tests |
| FR-26 | With AI off, answer from the lessons and the Music Engine and label the answer. | M | MT-16 |

## 5.5 Harmony Lab

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-27 | Build and save a chord loop of 4 to 8 bars with tempo and style; events stored in beats. | S | MT-19; tests/test_phuc_music_harmony_lab.py |
| FR-28 | Nine backing-track styles and a song mode with sections; rule-based chord suggestions with reasons. | S | ADR-010, 012, 013 |

## 5.6 Administration

| ID | Requirement | Pri. | Evidence |
|:--|:--|:--|:--|
| FR-29 | Statistics: learners, 7-day activity, accuracy, due cards, daily chart. | M | MT-24 |
| FR-30 | Create, edit, hide, reorder, soft-delete and restore lessons; edit blocks as drafts, publish, view and restore history. | M | tests/test_admin_quan_tri.py |
| FR-31 | Create practice questions from templates (Engine writes the explanation) and chord, scale and audio examples (up to 5 MB). | M | ADR-038, ADR-041 |
| FR-32 | Edit flashcards, skills (with prerequisite loop check) and sources; import content from YAML or JSON. | S | ADR-035, ADR-037 |
| FR-33 | Lock or unlock users; audit log of every action. | M | MT-26 |
| FR-34 | AI on/off switch stored in the database; API key only in the environment. | M | ADR-036 |
| FR-35 | Upload or paste documents; music-theory relevance gate; Gemini drafts checked by the Music Engine; long documents as resumable jobs; publish only by an administrator's click; quality table. | M | ADR-025, 028, 029, 033, 034, 042, 043 |

# 6. Non-functional requirements (NFR)

| ID | Category | Requirement | How it is met / checked |
|:--|:--|:--|:--|
| NFR-01 | Correctness | Music facts come only from the Music Engine; the front end and the LLM do not compute theory. | Design rule 1; Engine tests with music21 cross-check |
| NFR-02 | Availability | The learning loop works with AI_ENABLED=false. | MT-12, MT-16, MT-27 |
| NFR-03 | Security | Passwords hashed with bcrypt; tokens in HttpOnly cookies; hashed one-time tokens; rate limits on login and recovery. | tests/test_auth.py; e2e-live |
| NFR-04 | Privacy | No e-mail, name, password or user id is sent to Gemini. | tests/test_ai_gd3_guardrail.py |
| NFR-05 | Integrity | Published question versions immutable; soft delete for content and projects. | ADR-006; tests |
| NFR-06 | Portability | Six containers start with one command on Windows, macOS or Linux; images public on ghcr.io; offline load supported. | Release images workflow; Installation Guide |
| NFR-07 | Maintainability | CI runs backend tests on SQLite and PostgreSQL 16, front-end tests and build; migrations checked. | .github/workflows/ci.yml |
| NFR-08 | Usability | Vietnamese interface; light and dark themes; works at 390 px width; keyboard order and automated accessibility checks on the account pages. | frontend/e2e-live/truy-cap.live.ts |
| NFR-09 | Traceability | Every AI use is recorded; each question keeps its source. | docs/AI_USAGE.md; design rule 11 |
| NFR-10 | Performance | Interactive actions are expected to answer within about one second on a developer laptop; AI answers depend on Gemini (p95 1.7 s in the team's 30-question run). | Not re-measured for this release |

# 7. AI chapter

## 7.1 Role of AI

AI is used for three things only: (1) the AI Tutor's explanations, (2) drafting lessons and questions from documents uploaded by an administrator, and (3) local small models: a question router, a relevance classifier, a next-question correctness predictor and a fine-tuned embedding. AI never grades an answer and never changes a learner's data.

## 7.2 Controls

| Risk | Control |
|:--|:--|
| Wrong music facts | Server recomputes every note, interval and chord; mismatch causes one retry, then fallback |
| Invented citations | Only block ids present in the retrieved context are accepted |
| Prompt injection, off-topic requests | Guard before retrieval; refusal message |
| Personal data leak | Only question, last 6 messages, lesson excerpts, weak skill names and error code are sent |
| Unreviewed content reaching learners | AI drafts are drafts; only an administrator can publish |
| Cost and quota | Daily budget of Gemini calls counted in the database; rate limit per minute; automatic fallback on 429 |
| Provider outage | Rule-based fallback; AI switch for the administrator |

## 7.3 Evidence and honest limits

Retrieval over 115 questions: HitRate@5 93.0% with e5 and Qdrant against 86.0% for BM25 (team report, 15/11/2026). Thirty gold questions with Gemini: 30 of 30 answered with correct citations when paced, out-of-scope and attack questions blocked in all cases (04/11/2026). The recommender was evaluated on simulated learners only: **it has not yet proven quality with real learners.** The models are documented in the AI Models document.

# 8. Acceptance criteria (Given / When / Then)

| ID | Given | When | Then |
|:--|:--|:--|:--|
| AC-01 | A guest on the registration page | the password is weak | no account is created and the unmet rule is shown |
| AC-02 | Any user | the password is wrong 5 times in 15 minutes | the next login returns 429 and the page asks to retry in about 15 minutes |
| AC-03 | A user who forgot the password | they submit any e-mail address | the page shows the same message; the e-mailed link sets a new password once and old sessions stop working |
| AC-04 | The question "build D minor" | the learner types D F# A | it is wrong and the feedback says a major third was used instead of a minor third |
| AC-05 | A question answered wrongly twice | the second wrong answer is graded | the full explanation is shown |
| AC-06 | A skill with mastery m | a first-time correct answer is submitted | mastery becomes m + 0.3 × (1 − m); correct after wrong uses 0.5; wrong uses 0 |
| AC-07 | A lesson with an open question | the learner clicks Complete | the API returns 409 LESSON_NOT_MASTERED |
| AC-08 | A completed lesson | the learner opens Progress | its cards are due; a correct card moves to box 2 (2 days), a wrong card to box 1 (1 day) |
| AC-09 | AI_ENABLED = false | the learner asks which notes are in D minor | the answer comes from the lesson and the Music Engine (D F A) with a citation |
| AC-10 | An AI answer that names a note the Engine disagrees with | the pipeline checks it | it retries once and then uses the rule-based fallback |
| AC-11 | A prompt-injection message | it is sent to the AI Tutor | the Tutor refuses and reveals nothing |
| AC-12 | A learner | they open /admin | the page shows 403 |
| AC-13 | An administrator | they upload a document and request a draft | a draft with Music Engine flags is stored and is shown to learners only after the administrator publishes it |
| AC-14 | A clean computer with Docker | the release compose file starts | six services run and the health check reports the database and Redis as ok |

# 9. Out of scope and open items

| Item | Status |
|:--|:--|
| Proactive coaching (review reminders, congratulations) | Not built |
| AI-generated 10-question quiz | Not built; quiz uses the question bank |
| Harmony-assistant chat mode and AI ranking of chord suggestions | Not built |
| Melody, MIDI or audio export, sharing in Harmony Lab | Not built |
| Ear training, native mobile app, payments, public deployment | Out of scope |
| Recommender validated with real learners | Open; only simulated data so far |
| Merge of the phuc-music branch into main | Open decision of the group |

# 10. Traceability

| Business requirement | Functional requirements | Non-functional | Main code | Acceptance |
|:--|:--|:--|:--|:--|
| BR-01 | FR-01 to FR-05 | NFR-03 | backend/app/auth/, frontend/src/pages/public/ | AC-01 to AC-03 |
| BR-02 | FR-07 to FR-09, FR-12 | NFR-08 | frontend/src/components/learning/, backend/app/content/ | AC-07 |
| BR-03 | FR-10, FR-11, FR-13 to FR-15 | NFR-01, NFR-05 | backend/app/music_engine/, services/grading_service.py | AC-04, AC-05 |
| BR-04 | FR-16, FR-17, FR-19, FR-20 | NFR-01 | services/mastery_service.py, backend/app/ai/recommender/ | AC-06 |
| BR-05 | FR-18 | NFR-05 | services/review_scheduler.py | AC-08 |
| BR-06 | FR-21 to FR-25 | NFR-01, NFR-04 | services/ai_pipeline.py | AC-09 to AC-11 |
| BR-07 | FR-26 | NFR-02 | services/ai_pipeline.py (fallback) | AC-09 |
| BR-08 | FR-29 to FR-35 | NFR-05, NFR-09 | backend/app/admin/ | AC-12, AC-13 |
| BR-09 | FR-06 | NFR-03, NFR-04 | auth dependencies, AI guardrails | AC-02, AC-12 |
| BR-10 | FR-27, FR-28 | NFR-08 | backend/app/composition/ | MT-19 |
| BR-11 | FR-15 | NFR-08 | frontend microphone modules | ADR-032 |
| BR-12 | — | NFR-06, NFR-07 | docker-compose.release.yml, .github/workflows/ | AC-14 |

# 11. Assumptions and risks

| Item | Note | Mitigation |
|:--|:--|:--|
| Gemini free quota is small (about 30 learner questions per day in the project setting) | AI answers may fall back to the rule-based path | Fallback, counting of calls, administrator switch |
| Content quality depends on reviewers | Three lessons are still drafts | Only reviewed lessons are visible to learners |
| Recommender quality unproven with real learners | Only simulated data | Stated in every report; collect real usage later |
| Microphone input depends on room noise and device | Recognition errors possible | Typing, choice and piano input stay available |
