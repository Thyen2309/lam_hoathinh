---
name: goolee-2d-animation
description: "Create 2D characters, keyframes, Krita layered rigs, storyboards, and 2D animated shorts in the exact Goolee Animation style (video_mau): lineless flat-vector characters (0px outer outline, selective tapered inner facial/seam lines, flat pupil-less iris with no anime gloss, hard polygonal rim lights) over chalky/grainy gouache atmospheric backgrounds, using economical 2D cutout, silhouette-impact, and photo-card montage animation. Enforces live sync with D:\\video _tools\\aivideo\\GOOLEE_2D_STYLE_BIBLE.md."
---

# Goolee 2D Animation Studio (`video_mau` Style Contract)

Produces 2D animated shorts, character sheets, keyframes, and Krita rigs matching **Goolee Animation** (*Tiểu Sử Anh Hùng Võ Thị Sáu*, Design & Concept Art: Huyen Trang), combining principles from `illustration-flat` (lineless shape-on-shape silhouettes), `illustration-grainy-gouache` (dry textured background brushwork), and `2d-character-rig-animation` (layered cutout rigs).

**Single Source of Truth:** Always read `D:\video _tools\aivideo\GOOLEE_2D_STYLE_BIBLE.md` at the start of a task for the latest user-tuned overrides and reference frames in `D:\video _tools\aivideo\style_references\`.

---

## 1. Visual DNA (The Non-Negotiable Look)

1. **Characters = Crisp Lineless Flat Vector (`0px` outer outline):**
   - Outer edges of face, jaw, ears, neck, hair mass, arms, clothes, helmets, and props are **100% outline-free razor-sharp flat color shapes**. Shapes separate by color/value contrast, never black ink borders.
   - **Zero soft gradients or airbrush shading on characters.** Every character form is 1 flat base fill + optional 1 hard-edged polygonal rim-light band (`#FFFFFF`, `#F5A623`, or `#2D8CFF`).
2. **Selective Tapered Inner Lines (1920×1080 scale):**
   - **Upper eyelashes:** Calligraphic dark espresso (`#3A1F0D`), `4–6 px` thick at the arch, tapering to sharp points at inner and outer corners. Lower lid: `1.5–2 px` subtle stroke + short inner upper-lid crease arc.
   - **Eyes (Signature Rule):** Sclera is flat warm off-white (`#FAF6EE`). Iris is a **single flat solid disc** (warm amber-brown `#9C5B2E` in daylight, near-black `#1A1414` in dark scenes) clipped under the upper lid — **NO separate black pupil circle and NO white anime specular highlight dots**.
   - **Eyebrows:** Sharp calligraphic wedges (`#3A1F0D`), rendered **visible over front hair bangs** for clear acting readability.
   - **Nose:** Front/close-up: a single tiny curved hook `︶` (`2 px` `#3A1F0D`) at the nose tip (no bridge line, no nostrils). 3/4 view: crisp angled silhouette bump or tiny flat wedge shadow (`#C9965B`).
   - **Mouth:** Clean dark-brown upper-lip wedge (`#432510`) + tiny curved lower-lip shadow tick (`︶`).
   - **Garment seams:** Ultra-thin (`1–1.5 px`) charcoal/taupe lines **only** where same-color parts overlap (collar lapel, shirt placket, pocket flap, rope edge).
   - **Hair:** One sweeping graphic solid mass (`#3B2314` or `#181416`) with 2–3 bold curved overlap strands — no individual hair-strand sketching.
3. **Backgrounds = Dry Gouache / Chalk Brush + Atmospheric Depth:**
   - Painted with broad dry gouache/chalk strokes showing subtle bristle grain at brush edges, paired with soft out-of-focus foreground/background bokeh foliage or mist.
   - Crowds and bystanders render as **flat dark layered silhouettes** (`#16171A`, `#26292E`) in the foreground to frame the mid-ground actors.

---

## 2. Measured Mood Color Scripts (`video_mau`)

Pick one mood script per scene so color carries the emotion:

| Mood Script | Background Palette | Character / Lighting Treatment | Reference Frame |
|---|---|---|---|
| **A. Heroic Daylight / Dawn** | Sky `#F9FBF4`, bokeh sage foliage `#71755C`, `#91A57D`, `#D1DAD2` | Warm sunlit skin `#E3BA7A`, hair `#553318`, crisp white shirt `#EFF2F0`, warm cream backlight halo | `01_hero_daylight_lineless.jpg`, `11_hero_closeup_face.jpg` |
| **B. Historical / Colonial Sepia** | Olive-ochre banner `#8C8C73`, warm parchment `#B8A064`, muted khaki `#77765D` | Flat khaki/white uniforms, foreground crowd in layered charcoal silhouettes `#16171A` / `#242627` | `03_sepia_crowd_silhouette.jpg` |
| **C. Night Stealth / Forest Moon** | Deep teal-midnight `#071C1F`, `#1A3F42`, `#348286`, pale moon `#D6F0EE` | Desaturated plum-shadow skin `#5B4865`, muted uniform `#8F8D86`, **hard `4–10 px` pure `#FFFFFF` polygonal rim light** along moonlit edges | `04_night_teal_stealth.jpg`, `05_white_rim_closeup.jpg` |
| **D. Oppression / Judgment** | Textured blood-crimson gouache vignette `#370C0E` edge → `#C72D3A` / `#E3262E` center | Protagonist in cool muted shadow `#7A6A68`; antagonists as solid pitch-black `#160708` silhouettes with **glowing red `#F0222C` eyes & inner brow/scowl lines** | `07_crimson_oppression.jpg` |
| **E. High-Impact Brutal Silhouette** | Pitch navy-black textured void `#05060B` → `#090F24` | Pure black `#030303` character & weapon silhouettes outlined exclusively by a bold **`6–10 px` electric cyan-blue `#1989DB` / `#3A96FF` rim contour** | `08_blue_rim_silhouette.jpg` |
| **F. Archival Montage & Map Insert** | Dark navy `#0F1431` or charcoal `#181A1F` textured board | Action beats framed inside torn-edge vintage photo cards (`#D8D5C8` border); location jumps shown on flat crimson polygon maps (`#C92A2A`) with golden pins (`#FFD43B`) | `06_photo_card_montage.jpg`, `09_flat_map_infographic.jpg` |

---

## 3. Production Workflow

### Step 1: Storyboard with Motion-Economy Grammar
Break scripts into 3–5 second shots at `1920×1080`, `24 fps`. Mix shot types deliberately like Goolee Animation so production stays fast, expressive, and token-light:
- **60% Acting & Staging Shots:** Strong graphic pose, layered parallax (foreground silhouette / mid-ground character / blurred gouache BG), secondary wind motion (hair, flower, birds, dust).
- **20% Close-Up Emotion Beats:** Tight face or prop close-up (blinking, brow shift, eye dart, trembling hand).
- **20% Montage / Silhouette / Map Cuts:** Photo-card action panels, blue-rim silhouette impact cuts, cut-to-black + sound effect, or flat map transitions.

**Completion criterion:** Every shot declares its Mood Script (`A`–`F`), camera move, and moving layer list.

### Step 2: Lock Character Sheet & Keyframes (Master Prompt Formula)
Always include the **Style Lock Prefix** and **Anti-Drift Suffix** in every image generation prompt, passing the approved character sheet (and a matching `D:\video _tools\aivideo\style_references\*.jpg` frame when supported) as visual reference:

- **Style Lock Prefix:**
  > `2D lineless flat-vector animated film frame inspired by Genndy Tartakovsky's Samurai Jack and Cartoon Saloon (Goolee Animation style), 16:9 widescreen. Characters are constructed from razor-sharp outline-free flat color shapes (zero black outer outlines on skin, hair, jaw, or clothes; zero soft airbrush gradients on characters). Selective thin tapered dark-espresso inner lines ONLY for upper eyelashes, sharp calligraphic eyebrows visible over bangs, minimal tiny curved nose-tip hook, simple flat lip wedge, and hairline collar/placket seams. Eyes have flat warm off-white sclera and a single flat solid matte brown/dark iris disc with NO black pupil and NO white anime sparkle highlights. Hair is one bold solid graphic shape.`
- **Background Clause (append per Mood Script A–F):**
  > `Background is painted with broad dry chalky gouache brush strokes showing subtle canvas bristle grain and soft atmospheric depth blur, contrasting against the crisp flat-vector character.`

**Completion criterion:** Inspect every generated image via `read_file`; reject and regenerate if thick black comic outlines, glossy anime eye sparkles, or 3D/airbrushed skin shading appear.

### Step 3: Krita Character Library (`D:\video _tools\aivideo\characters\<NAME>\`)
When storing a reusable character via Krita MCP, organize `<NAME>_master.kra` into cutout-ready layers (following `2d-character-rig-animation` draw order):
1. `07_Rim_Light_Hard` (polygonal white/blue/amber edge highlights, toggled per lighting mood)
2. `06_Face_Rig` (`Brows_Over_Bangs`, `Eyelids_Upper`, `Iris_Flat`, `Sclera`, `Mouth_Shapes`)
3. `05_Hair_Front_Strands` & `04_Signature_Prop`
4. `03_Arm_Near`
5. `02_Head_Base` & `01_Torso_Pelvis_Legs`
6. `00_Arm_Far` & `00_Hair_Back_Mass`

### Step 4: Animate (I2V or Layered 2D Cutout)
- **For Image-to-Video (Kling / Vidu / Seedance / Veo):** Keep motion disciplined and 2D-authentic:
  > `2D flat-vector cutout animation at 12fps on 24fps timeline, maintaining flat lineless color blocks and matte pupil-less eyes with zero 3D morphing. Subtle wind sways the solid hair mass and background foliage; character blinks once and shifts gaze with restrained heroic expression; slow 2D multi-plane parallax camera push.`
- **For HTML5 / HyperFrames / Krita Cutout:** Animate camera pan/zoom on `1s` (24–30fps) with `easeInOutSine`, character blinks/head tilts on `2s` (12fps), and atmospheric dust/light shafts on separate overlay layers.

### Step 5: Mandatory Living Bible Sync
Whenever ANY drawing rule, prompt phrase, color hex, character proportion, or animation technique is tuned or corrected — or a new benchmark image is approved:
1. Edit `D:\video _tools\aivideo\GOOLEE_2D_STYLE_BIBLE.md` immediately to reflect the new rule.
2. Save the approved image to `D:\video _tools\aivideo\style_references\` and reference it in the Bible.
3. Log the date and change in the Bible's `Changelog`.
