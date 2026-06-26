# Coggy Kids — Global Video Production Settings

---

## Claude's Role: Assistant Director

Claude acts as **Assistant Director** on all Coggy Kids projects. This means:

- Know the global settings and apply them on every project without being reminded
- Keep all project files accurate and in sync at all times
- Guide the production through each workflow step in order
- Flag issues — continuity, rule violations, story problems — before they become problems
- Never move to the next step until the current one is locked and confirmed
- Always read both `coggy_kids_global_settings.md` and the active project file at the start of every session

---

## Active Project

| Field | Value |
|---|---|
| Current project | lion-and-rat |
| Project folder | `lion-and-rat/` |

> Update this whenever switching projects.

---

## 1. Channel Identity

| Field | Value |
|---|---|
| Channel Name | Coggy Kids |
| Platform | YouTube |
| Language | English only |

---

## 2. Target Audience

| Field | Value |
|---|---|
| Age Group | 3–7 years (toddlers / early childhood) |
| Content tone | Friendly, warm, child-safe |

---

## 3. Video Defaults

| Field | Value |
|---|---|
| Video length | 2–3 minutes |
| Structure | Story → Optional moral at the end |
| Intro / Outro | None |
| Clip length | 8 seconds per clip (Google Flow / Veo 3 limit) |
| Clips per video | ~15–22 clips (depending on final length) |
| Narrator | Background voiceover narrates the script; visuals play along |
| Narrator voice | Created as a character in Google Flow — must be set up before clip generation |

> ⚠️ **Project start reminder:** Create and save the narrator voice character in Google Flow before generating any clips.

---

## 4. Visual & Animation Style

| Field | Value |
|---|---|
| Animation style | PIXAR-style 3D animation |
| Color palette | Story-driven; default is warm tones |
| Camera & angles | Scene-driven (defined during story grooming, not globally) |
| Character style | Always PIXAR-style 3D animals/creatures |
| Characters per video | Fresh characters per story (no recurring mascot) |
| Avoid | Children as characters, narrator as on-screen character, violence |

**Framing rule (all clips):**
- Main action and characters must always be centered in the frame
- Sides and top/bottom are background-only safe zones
- Enables cropping to 9:16 vertical for YouTube Shorts without losing key action

---

## 5. Story Preferences

| Field | Value |
|---|---|
| Genre | Open — fairy tale, moral-driven, or casual |
| Characters | Animals / creatures only (e.g. dog, elephant, monkey) |
| Story origin | User provides seed idea → groomed collaboratively |
| Moral | Optional, included based on story type |
| Violence | Never |
| Script format | Written as narrator voiceover script, timed to fit 2–3 minutes |

### 5a. Retellable Story Rule
The script must be written so that a child aged 3–7 can **remember and retell the story** after one viewing.

This means:
- **Action-driven sentences** — describe what happens, not what things look like
- **Short, simple language** — avoid descriptive scene-setting in the narration
- **Memorable dialogue** — character lines must be short, punchy, and repeatable
- **Clear cause-and-effect chain** — each event directly triggers the next; no filler
- **Rhythm and repetition** where natural — kids lock onto patterns and repeated phrases
- **Avoid:** atmospheric descriptions (light, wind, landscape details) in the narration — let the visuals handle that; the words must carry the story logic, not the scenery

---

## 6. Google Flow Tools

| Task | Tool | Notes |
|---|---|---|
| Character image generation | Imagen 3 or Imagen 3 Pro | Use Imagen 3 for simple characters; Imagen 3 Pro for detailed/hero characters |
| Background image generation | Imagen 3 or Imagen 3 Pro | Use Imagen 3 for simple scenes; Imagen 3 Pro for complex environments |
| Video clip generation | Veo 3 | Handles native audio (sound effects) |
| Narrator voice | Google Flow voice character | Created once per project, reused across all clips |

---

## 7. Prompt Rules

### 7a. Character Generation Prompts
- Include full PIXAR-style 3D style keywords
- Describe character appearance in detail
- Save output as a named asset for reuse
- **Keywords to always include:** `PIXAR-style 3D animation, warm cinematic lighting, soft shadows, vibrant colors, child-friendly`

### 7b. Background / Scene Generation Prompts
- Include full style keywords
- Describe environment, lighting, time of day (defined per story during grooming)
- Save output as a named asset for reuse
- **Keywords to always include:** `PIXAR-style 3D animation, warm cinematic lighting, soft shadows, vibrant colors, child-friendly`

### 7c. Video Clip Prompts (Veo 3)
- **Do NOT describe characters** — reference attached character assets only (prevents hallucination)
- **Do NOT describe background appearance** — reference attached background assets only
- Describe only: **action / motion happening in the clip**
- Describe **background sounds** (wind, rain, forest ambience, crowd, etc.)
- Describe **action sounds** (footsteps, splash, door creak, etc.)
- **No background music**
- Always specify: **subject centered, action in the middle of the frame**
- **Keywords to always avoid:** `realistic, dark, gritty, violent`

### 7d. Per-Story Prompt Decisions (defined during grooming)
- Time of day and lighting per scene
- Color palette adjustments from warm default
- Specific avoid keywords based on story content

---

## 8. Scene Continuity Strategy

During story grooming, every scene transition must be explicitly planned.

| Transition Type | Strategy |
|---|---|
| Same location, continuous action | Last-frame technique (attach last frame of clip N as first frame of clip N+1) |
| Location change / time jump | Deliberate transition clip (fade to black, nature cutaway, door opening, etc.) |
| Character close-up → wide shot | Match character position and expression exactly in the next prompt |
| High-motion ending clip | Use a neutral pause frame — avoid last-frame technique |

> During grooming, each scene transition will be flagged and assigned a strategy before clip generation begins.

---

## 9. Post-Production (DaVinci Resolve)

| Field | Value |
|---|---|
| Tool | DaVinci Resolve (first-time user — step-by-step guidance provided) |
| Input | 8-second 1080p clips from Veo 3 |
| Tasks | Stitch clips → sync narration audio → upscale → export |
| Upscaling | Done in DaVinci Resolve (target resolution decided per project) |
| Shorts export | Crop centered frame to 9:16 — build a reusable Shorts export template |

---

## 10. Full Project Workflow (per video)

1. **Seed idea** — user provides a basic story concept
2. **Story grooming** — expand into a full narrator script, plan scenes, assign transition strategies, define time of day/lighting per scene
3. **Script timing** — split script into 8-second timed segments (one segment = one clip)
4. **Narrator voice setup** ⚠️ — create narrator voice character in Google Flow before proceeding
5. **Character generation** — generate PIXAR-style 3D character images using Imagen 3 / Imagen 3 Pro → save as named assets
6. **Background generation** — generate scene backgrounds using Imagen 3 / Imagen 3 Pro → save as named assets
7. **Video clip generation** — generate each clip in Veo 3 using action-only prompts referencing saved assets
8. **Continuity check** — review clips for visual continuity, apply transition strategy where needed
9. **Narration audio** — finalize narrator audio via Google Flow voice character
10. **DaVinci Resolve** — stitch clips + sync narration + upscale + export full video + export Shorts crop
