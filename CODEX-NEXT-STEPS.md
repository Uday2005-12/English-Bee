# Codex continuation prompt

Open this folder as the workspace in OpenAI Codex. Read `README.md`, `BUILD-NOTES.md` and this file before editing.

You are continuing the English Bee application for National University Bangladesh English Literature Honours Second Year, session 2024–25.

## Preserve these product decisions
- Keep the lightweight vanilla HTML/CSS/JavaScript + JSON architecture.
- Keep the warm cream-and-green visual direction, literary symbols, poet portrait cards and book-like reader.
- Keep it responsive for Windows desktop and Android phones.
- Keep offline reading as a core requirement.
- Preserve bookmarks, private notes, search, dark reading mode and the four course codes.
- Romantic Poetry must be poet-centred, not a collection of disconnected poem summaries.
- Main explanations should be English, with Bengali meanings for difficult vocabulary.
- Do not add progress dashboards, quizzes, flashcards, streaks, gamification, notifications or social features.

## First tasks
1. Run the app locally and inspect the existing navigation and storage behavior.
2. Fix any bugs you find before adding features.
3. Improve portrait reliability by downloading the credited Wikimedia Commons public-domain portraits into `assets/poets/`, checking the correct file and license, then changing `data/poets.json` to use local image paths. Keep attribution in `CREDITS.md`.
4. Make the Service Worker cache the local portraits and all app content so reading and portraits remain available offline.
5. Replace the Google Fonts dependency with local/system font fallbacks or bundle fonts only when licensing and file size are appropriate.
6. Expand the lessons to medium-long, independently understandable study material, using the official NU syllabus and primary texts as authority. Never invent quotations, poem lists or plot details.
7. For Romantic Poetry, complete each poet profile with biography, historical background, place in Romanticism, major works, themes, forms, style, language, imagery, symbolism, techniques, representative poem analysis and contribution. Cover every prescribed poem listed in `BUILD-NOTES.md`.
8. For Drama, provide background stories, plot, character analysis, dramatic form, themes and techniques for each prescribed play.
9. For History, expand every period chronologically with historical context, characteristics, genres, writers and transitions.
10. For Postcolonial Literature, explain concepts and analyze all prescribed authors and texts, including Bangladesh context.
11. Add developed examination questions and answers. Aim for at least 7–8 meaningful lines where the topic warrants it. Do not force separate short/broad categories.
12. Test on current Chrome/Edge desktop and Android Chrome; verify offline operation, IndexedDB persistence, responsive layout, accessibility and search.

## Content quality rule
Do not label the application “complete” until every prescribed syllabus topic has substantial, checked content. Clearly mark unfinished topics as “Coming next” or “Content under preparation” rather than displaying shallow filler as a finished lesson.
