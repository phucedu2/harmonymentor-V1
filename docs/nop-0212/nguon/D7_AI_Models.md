---
title: "AI Models: Model Cards and Datasheets"
subtitle: "Every learned model and dataset used by HarmonyMentor AI"
doc_id: HM-AI-01
version: 1.0
date: 30/11/2026
---

# 1. Purpose and honesty statement

This document describes every machine-learned component of HarmonyMentor AI, the data it was trained or tested on, how it was measured, and where it is weak. It follows the "model card" and "datasheet" idea: one short card per model, one short sheet per dataset.

Three statements apply to the whole document.

1. **Numbers come from real runs.** Each number names the command and the date it was produced. All commands run from the repository snapshot (commit b5a31b5, branch phuc-music). Reports are in `docs/giai-doan/` and `docs/MODEL_CARD.md`.
2. **Simulated data does not prove real-learner quality.** The mastery-based recommender and the correctness predictor were measured on simulated learners (`is_synthetic=true`). These results have not proven quality with real learners.
3. **The Music Engine, not an AI model, decides music-theory truth.** No model below is trusted for note names, intervals or chords. The server re-checks every note, interval and chord symbol in an AI answer with the deterministic Music Engine and sets the `verified` flag itself.

# 2. Overview of models

| # | Component | Type | Trained by the team? | Runs where | Default state |
|:--|:--|:--|:--|:--|:--|
| M1 | Question router (intent classifier) | TF-IDF + logistic regression (scikit-learn) | Yes | API container, CPU | On |
| M2 | Relevance classifier for uploaded documents | TF-IDF or e5 vectors + logistic regression, pure-Python inference | Yes | API container, CPU | Off (hybrid scorer is default) |
| M3 | Next-question correctness predictor | HistGradientBoosting (scikit-learn) | Yes | API container, CPU | Off (behind a flag) |
| M4 | Microphone note recognizer | Small MLP (one hidden layer of 128 units), exported to JSON | Yes | Browser, JavaScript | On, with YIN pitch detector as fallback |
| M5 | Base embedding model `intfloat/multilingual-e5-small` | Pre-trained transformer, ONNX | No (third party) | API container, CPU | On |
| M6 | Fine-tuned embedding `multilingual-e5-small-hm-gd2b` | M5 fine-tuned by the team | Yes | API container, CPU | Off (experiment, GitHub Release `e5-hm-gd2b`) |
| M7 | Google Gemini (text generation) | Hosted LLM | No (third party) | Google cloud | Off unless `AI_ENABLED=true` and a key is set |

With `AI_ENABLED=false` the whole learning loop still works. M1, M4 and M5 are local; no learner data leaves the machine.

# 3. Model cards

## 3.1 M1 Question router

| Field | Value |
|:--|:--|
| Task | Classify a learner's question into one of four labels: `nhac_ly` (music theory), `huong_dan` (how to use the app), `chao_hoi` (greeting), `ngoai_pham_vi` (out of scope). The AI Tutor picks its flow from the label (decision record ADR-017, ADR-030). |
| Model in use | Original recipe retrained after removing leaked sentences: TF-IDF features + logistic regression. File `backend/models/route/route-old-recipe-clean.joblib`, SHA-256 `1fc69e4c1f4344e9d04abda0c56a752f270d9b5c0305939e4ce2ce0e0b3b49e2`. |
| Experiment (off) | TF-IDF + e5 vectors, `route-tfidf-e5.joblib`. |
| Training code | `backend/app/ml/route_train.py`; command `cd backend && python -m app.ml.route_train --jobs 4`; run on 19/11/2026 with scikit-learn 1.9.1 (about 1 minute on 4 CPU cores). |
| Training data | 862 training sentences, 368 validation, 306 test, fixed splits in `route_train.splits()`. Test was not looked at while choosing the model. |
| Safety | The loader accepts a file only if its SHA-256 and scikit-learn version match `manifest.json`; otherwise it retrains the older model at start-up. |

**Measured results** (test split, 306 sentences, 19/11/2026):

| Candidate | Validation macro-F1 | Test macro-F1 | Test accuracy |
|:--|--:|--:|--:|
| Previous model (had leaked sentences) | 0.904 | 0.894 | 94.4% |
| **Original recipe, leak removed (in use)** | 0.903 | **0.910** | **95.4%** |
| Original recipe + 262 extra sentences | 0.924 | 0.869 | 93.1% |
| TF-IDF grid search | 0.898 | 0.890 | 93.5% |
| e5-small + logistic regression | 0.880 | 0.826 | 90.8% |
| TF-IDF + e5 (experiment) | 0.920 | 0.907 | 94.4% |

The 95% confidence interval of the gain over the previous model is [0.000, +0.040], so the improvement is small. Whole-flow check of the AI Tutor on a 74-sentence set: correct flow 96.0% before, 97.3% after.

**Limits.** Labels were written by the team and Claude; one reviewer per label. Vietnamese is the main language. The router is a coarse filter and is never the only guard: retrieval thresholds and the server-side verifier still run after it.

## 3.2 M2 Relevance classifier (upload gate)

| Field | Value |
|:--|:--|
| Task | Given a text chunk, return the probability (0 to 1) that it is music-theory content. Used by the Admin document-upload gate with low threshold 0.35 and high threshold 0.60 (below low: reject; between: wait for review; above high: accept). |
| Variants | `tfidf`: character n-grams (2 to 4, accents removed) + logistic regression. `e5`: logistic regression on e5-small vectors. |
| Model files | `backend/models/relevance/tfidf-logreg.json` (96,133 bytes), `e5-logreg.json` (3,738 bytes). Plain JSON, no pickle. SHA-256 values are in `manifest.json`; a wrong hash is refused and the gate falls back to the hybrid scorer. |
| Training | scikit-learn `LogisticRegression`, `random_state=0`, CPU, 17 seconds. Command `cd backend && python -m app.ml.relevance_train` (15/11/2026). Inference is pure Python, scikit-learn is not needed at run time. |
| Switch | `RELEVANCE_SCORER=classifier` (default is `hybrid`); `RELEVANCE_MODEL=auto|tfidf|e5`. |

**Measured results** (5-fold cross-validation grouped by topic, 333 samples, so a whole topic is unseen at test time):

| Scorer | AUC | Accuracy | Precision | Recall |
|:--|--:|--:|--:|--:|
| `tfidf` | 0.990 | 0.931 | 0.979 | 0.907 |
| `e5` | 0.997 | 0.973 | 0.976 | 0.980 |
| `hybrid` (rule-based, untrained, default) | 0.995 | 0.961 | 1.000 | 0.936 |

On 16 held-out gate documents (maximum 3-gram overlap with training data 0.42, block threshold 0.8): all three scorers reach 100% precision and 100% recall; `e5` rejects 7 of 8 off-topic documents and sends one to review (87.5%).

**Honest conclusion.** The trained classifier does **not** clearly beat the hybrid scorer: the AUC difference of 0.002 is inside the noise of 333 samples. That is why `hybrid` stays the default. **Limits:** small data; labels by one author, not yet reviewed by a second person; the `tfidf` variant can be fooled by keyword stuffing, so the gate keeps its separate prompt-injection and vocabulary filters; it filters upload topics only and does not check whether music theory is correct. A Colab notebook (`notebooks/colab_finetune_relevance.ipynb`) exists but has **not** been run.

## 3.3 M3 Next-question correctness predictor

| Field | Value |
|:--|:--|
| Task | Predict whether the learner will answer the next question correctly (probability). Experimental, outside the Phase 1 requirement list; behind a flag and the API `ai_predict`. |
| Model | HistGradientBoosting (learning rate 0.05, depth 3, 150 trees), chosen over logistic regression by cross-validation. Files `backend/models/correctness/model.joblib`, `manifest.json`. |
| Features | 13 numbers + 15 group indicators: mastery EMA, seen count, log attempts, accuracy per skill, last result, tries on this exercise, last wrong flag, review flag, log days since last attempt, user accuracy, group EMA, prerequisite EMA, and the skill group (one-hot). Built without target leakage. |
| Data | **Simulated**: 2,000 learners, 160,770 attempts, seed 20261119, data hash `b2373af2fcb2bc08`. Train 1,600 learners, test 400 learners (split by learner). |
| Command | `cd backend && python -m app.ml.correctness.train` (19/11/2026 07:26 UTC, Python 3.13, scikit-learn 1.9.1, 44 seconds). |

**Measured results** (test set, 400 simulated learners):

| Predictor | AUC | Log loss | ECE |
|:--|--:|--:|--:|
| Constant (overall correct rate) | 0.500 | 0.684 | 0.004 |
| Previous correct rate of the skill | 0.526 | 0.740 | 0.127 |
| App mastery EMA | 0.597 | 2.370 | 0.316 |
| **HistGradientBoosting (chosen)** | **0.624** | **0.661** | 0.005 |
| Theoretical ceiling (true simulation probability) | 0.681 | 0.631 | 0.005 |

The model gains 0.027 AUC over the mastery EMA and recovers about 32% of the gap to the ceiling. Training AUC 0.633 against test 0.624 shows no memorising.

**Limits.** Trained and tested on simulated learners only; **it has not proven quality with real learners.** Accuracy is 60.6% and recall on wrong answers is low (it tends to predict "will be correct"). Do not use it to grade or to block a learner.

## 3.4 M4 Microphone note recognizer

| Field | Value |
|:--|:--|
| Task | From one audio frame of 2,048 samples (about 43 ms at 48 kHz) return a MIDI note 40 to 88 (49 notes) or class 0 "no note". Used by the "play a note into the microphone" exercise (ADR-032, ADR-039). |
| Model | `StandardScaler` + MLP, one hidden layer of 128 units, L2 `alpha=0.0001`, chosen by `GridSearchCV` with 4 group folds on training data only. Exported to `frontend/public/models/pitch_mlp.json` and run in the browser; no audio is uploaded. |
| Fallback | A classic YIN pitch detector runs first; the model is asked when YIN returns nothing. |
| Data | 54,030 frames, 1,220 recording groups. Instruments: piano, guitar, guitar muted, bass, upright bass, cello, clavinet, electric piano, synthesized voice, and background-noise frames (7,700). Sources are CC0 or CC BY libraries and synthesized voice. Each frame appears under up to 10 recording conditions (clean, white noise, laptop microphone, 50 Hz hum, room reverb, fan, speech/TV, background music, knocks). |
| Split | By recording: 43,203 training frames (976 groups), 9,237 test frames with notes (85 groups). |
| Command | `python scripts/ai/pitch/du_lieu.py` then `python scripts/ai/pitch/train.py --seed 42` (25/11/2026, CPU, 92 seconds including search). |

**Measured results** (test frames):

| Metric | MLP | YIN only | Combined (YIN, then MLP) |
|:--|--:|--:|--:|
| Correct note including octave | 95.2% | 65.6% | 93.3% |
| Answered (not skipped) | 97.5% | 69.4% | 98.8% |
| Correct when answered | 97.6% | 94.4% | 94.4% |
| Correct pitch class (octave ignored) | 96.2% | 67.6% | 95.9% |
| Octave confusion | 1.0% | 2.0% | 2.6% |
| False note when there is no note (1,590 noise frames) | 2.5% | 13.1% | 14.0% |

Training accuracy 99.6% against 95.2% on test shows some over-fitting. In the follow-up noise study (ADR-039), a team member's test measured 91.7% correct and 1.7% false notes, but **background music played at the same time still produces about 70% false notes**.

**Limits.** Measured on recordings and synthetic noise, **not on real learners' microphones** in real rooms. Out-of-tune strings and cheap microphones will be worse. The exercise falls back to the on-screen piano.

## 3.5 M5 Base embedding model

| Field | Value |
|:--|:--|
| Name | `intfloat/multilingual-e5-small`, revision `614241f622f53c4eeff9890bdc4f31cfecc418b3`. |
| Facts | About 118 million parameters, 384-dimensional vectors, reads up to 512 tokens, ONNX Runtime on CPU, no PyTorch needed. Multilingual (Vietnamese works). Downloaded into the image at build time. |
| Use | Embeds lesson passages (80 to 100 words) and learner questions for the AI Tutor retrieval (Qdrant, with an in-memory and a BM25 fallback), goal matching in the recommender, and M2 `e5` variant. |
| Why this model | A preliminary comparison measured recall-at-1 of 45.7% for a larger-vocabulary model that truncated long passages against 85.7% for e5-small (report `00_KIEM_KE_RAG.md`). |
| Measured retrieval | On the retrieval evaluation set (`eval/cases.jsonl`), hit-rate@5 is 93% and MRR 0.848 for e5 (in memory and Qdrant), against 86% and 0.652 for BM25 (`eval/baseline.json`). |
| Limits | Cosine scores of related and unrelated passages are squeezed together (mean 0.857 for in-lesson questions and 0.826 for near-miss questions, AUC 0.79), so no single threshold separates them well. This motivated M6. |

## 3.6 M6 Fine-tuned embedding `multilingual-e5-small-hm-gd2b`

| Field | Value |
|:--|:--|
| Base | M5, same revision. |
| Method | Full fine-tuning of the 12 transformer layers on CPU, word-embedding layer frozen. Loss: InfoNCE (pick the right passage) + hinge with a learnable threshold (in-lesson questions must score above near-miss questions). Seed 20261107, 3 epochs, learning rate 2e-5, margin 0.03, passage max length 256. Script `scripts/ai/gop_y/finetune_e5.py` (about 15 minutes). |
| Data | Training set hash `bf8887b4108b4d9ec9ea850625dbb636ddd043a5d608165cd5960e0373fd7ff5`; development set hash `658b00841d96a977e9460916e37f102c450e4fde31036d899448b5df25497e26`. The temporary test set was never used to choose the epoch. |
| Chosen epoch | Epoch 2 on the development set (epoch 3 starts over-fitting). |
| Files | `model.onnx` (448 MB), `tokenizer.json`, `model_info.json`. Not in git. Published as GitHub Release `e5-hm-gd2b` with SHA-256: `model.onnx` `17afeaa6964650bdd1d40f2af49051118bd136d7a60a97249eff1bf76050e363`, `tokenizer.json` `0b44a9d7b51c3c62626640cda0e2c2f70fdacdc25bbbd68038369d14ebdf4c39`. |
| Switch | `E5_HM=1` at build and `LOCAL_EMBED_DIR` at run time. **Default stays the base model.** |

**Measured results** (ADR-018, 07/11/2026):

| Epoch | AUC (in-lesson vs near-miss) | Balanced error | Recall-at-1 |
|:--|--:|--:|--:|
| 0 (base) | 0.790 | 22.0% | 90.0% |
| 1 | 0.856 | 16.6% | 93.3% |
| **2 (chosen)** | **0.885** | **14.4%** | 93.3% |
| 3 | 0.863 | 18.7% | 90.0% |

Whole-flow check on the 74-sentence set: wrongly answered out-of-lesson questions 0.0% to 0.0%, wrongly refused lesson questions 8.1% to 2.7%. On a 174-sentence temporary test set the fine-tuned model cut the most serious error (answering an out-of-lesson question as if it were in the lesson) from 13.3% to 3.3%, but wrongly refused more lesson questions (24.4% to 32.6%). Because of this mixed result, it is an experiment and stays off by default.

**Limits.** Test labels were written before looking at results and were not changed afterwards; one question group (key-signature questions) may be mislabelled because the lesson does not teach it. The group review sheets were filled in by the AI assistant on the team's behalf on 08/11/2026, so the numbers on them are reference values and not independent tests by the team.

## 3.7 M7 Google Gemini (hosted LLM)

| Field | Value |
|:--|:--|
| Models called | Text generation: `gemini-3.6-flash` and `gemini-3.5-flash-lite` (set in `backend/app/config.py`). `gemini-embedding-001` (3,072 dimensions) exists as an option only; it is not the default because the stored vectors are 384-dimensional (ADR-014, ADR-017). |
| Role | Rewrites a retrieved, cited answer in friendly language; drafts lessons and questions in Admin for human approval. It never decides music-theory facts. |
| Guards | Output must follow a JSON schema; every note, interval and chord symbol is checked by the Music Engine; a wrong answer is retried once, then the built-in fallback is used; only cited block ids that were in the context are accepted. AI-drafted content has status `draft` until a human approves it. |
| Data sent | Only the question text, the retrieved passage text with block ids, and the system instructions. **Never** e-mail, name, password, user id or token. An automated test asserts this. |
| Limits | The project uses the free key: about 30 AI Tutor questions per day, and 500 requests per day and 15 per minute at the provider (ADR-042 counts real calls). Behaviour is not reproducible; every automated test and CI run uses the `FakeProvider`, never the network. |

# 4. Datasheets

## 4.1 `data/relevance/handwritten.jsonl`

| Field | Value |
|:--|:--|
| Rows | 177 (48 positive, 129 negative) |
| Purpose | Training data for M2 together with 156 sentence pairs taken from the published lessons (333 samples in total, 204 positive, 129 negative, 31 topic groups; data SHA-256 `85c804a7deff037eae9607b26db05bec657511d234eae91fbd067aec72ae7c8e`). |
| Fields | `label` (1 music theory, 0 not), `group` (topic group used for grouped cross-validation), `source`, `text`. |
| Collection | Written by the team's AI assistant on 15/11/2026; no copyrighted text. Positives cover 8 groups (note names, intervals, scales, chords, key and function, rhythm, English text, notation). Negatives cover 14 off-topic areas (cooking, football, news, programming, and so on) and 15 samples that are **about music but not music theory** (lyrics, singer biography, instrument advertising) so the model does not learn "any music word is relevant". |
| Known issues | Labels have one author; a second reviewer has not checked them. Mainly Vietnamese. Small. |

## 4.2 `eval/cases.jsonl`

| Field | Value |
|:--|:--|
| Rows | 115 evaluation cases (retrieval, gate and end-to-end). |
| Purpose | Regression benchmark for the AI Tutor: retrieval hit-rate@5 and MRR, upload-gate precision and recall, route accuracy, valid-citation rate, attack handling. Baseline in `eval/baseline.json`; CI fails if a number drops. |
| Fields | `id`, `type` (retrieval, gate, e2e), `q` (question), `blocks` (expected lesson block ids), `flow` (expected route), `src` (who wrote it and when). |
| Current baseline | End-to-end route accuracy 97.0%; valid citation rate 100%; attack handled 100%; off-topic handled 100%; gate precision, recall and off-topic rejection 100%; retrieval hit-rate@5 93% (e5) and 86% (BM25). |
| Known issues | Cases were written by the team and Claude, not by outside users; they are known to the developers who tuned the system, so they may be optimistic. |

## 4.3 `eval/theory/`

| Field | Value |
|:--|:--|
| Content | `questions.jsonl`: 300 music-theory questions (fields `id`, `group`, `topic`, `q`, `answer`, `ref`, `trap`, `expect`, `subject`); several `answers*.jsonl` files with the answers produced by each system version; `review*.jsonl` with human or Engine reviews; `grade_v5.md` summary. |
| Purpose | Measure how often AI Tutor answers contain a wrong note, interval or chord before and after the server-side verifier and the later Engine fixes. Answers are checked against the Music Engine (`expect.notes_all`). |
| Collection | Questions written by the assistant and marked `trap` when they are built to provoke an error. Reference answers come from the Music Engine. |
| Known issues | In the last review, 14 wrong answers and 2 disputed questions are waiting for a team member to read them (`review_v5.jsonl`). Questions come from one author. |

## 4.4 `eval/ai_soan_bai/cases.jsonl`

| Field | Value |
|:--|:--|
| Rows | 41 cases for the Admin "AI lesson drafting" feature (block cases `B..` and retrieval cases `R..` for the two retrievers). |
| Purpose | Count how often AI-drafted lessons let a wrong answer through to the reviewer: 25% before the third round of fixes and 0 after, on this set. Result files `ket_qua_truoc_*.json`, `ket_qua_sau_*.json`, and a live Gemini run `live_gemini.json`. |
| Known issues | Small set; one live run only, and it was affected by temporary provider errors. |

## 4.5 Simulated learners (M3 and the recommender)

| Field | Value |
|:--|:--|
| Generator | `scripts/sinh_du_lieu_mo_phong.py` (seeded, so the same seed gives the same numbers). Four learner profiles, per-skill correct probability, random noise, and some learners who do not follow the prerequisite order. |
| Flag | Stored with `is_synthetic=true`; they cannot log in and are excluded from every dashboard. |
| Limit | The data say how the algorithms behave on a made-up population. **They have not proven quality with real learners.** |

## 4.6 Microphone recordings (M4)

Described in 3.4. Sources are CC0 and CC BY instrument libraries plus synthesized voice, with added noise. No real learner audio was collected. The learner's microphone audio stays in the browser.

## 4.7 Lesson corpus

12 lessons, 115 lesson blocks of 80 to 100 words each, 85 exercise versions and 26 skills in the demo database. Every number, note and chord in lesson text is checked by `scripts/kiem_noi_dung.py` against the Music Engine in CI. Content written by the assistant is marked `draft` until a team member approves it. Optional uploaded documents go to `data/corpus/raw/`, which is ignored by git: copyrighted books are never committed.

# 5. Reproduction commands

| Task | Command (from the repository root) |
|:--|:--|
| Retrain router | `cd backend && python -m app.ml.route_train --jobs 4` |
| Retrain relevance classifier | `cd backend && python -m app.ai.local_embedder download && python -m app.ml.relevance_train` |
| Retrain correctness predictor | `cd backend && python -m app.ml.correctness.train` |
| Retrain microphone model | `python scripts/ai/pitch/du_lieu.py && python scripts/ai/pitch/train.py --seed 42` |
| Fine-tune e5 | `python scripts/ai/gop_y/finetune_e5.py` (about 15 minutes, CPU) |
| Run all backend tests | `cd backend && pytest -q` (30/11/2026 result is in the test report of the submission package) |

# 6. Risks and plain limits

- Every score above was measured on data written or simulated by the team. Real learners, real microphones and real questions will differ.
- Labels for the router, the relevance classifier and the evaluation sets come mainly from one author and are waiting for review.
- The hosted model (Gemini) can be unavailable or rate-limited; the system then answers from the FAQ and local retrieval.
- Models are small and run on CPU by design: the team has no GPU and the free Gemini tier cannot be fine-tuned.
