import subprocess, sys
from pathlib import Path
import imageio_ffmpeg

base = Path(__file__).resolve().parent
clips_dir = base / "scenes" / "miniworld_30s_v3"
audio_path = base / "scenes" / "miniworld_ep01_30s" / "master_audio.m4a"
out_mp4 = base / "san_pham" / "miniworld_miniworld_30s_v3.mp4"
out_mp4.parent.mkdir(parents=True, exist_ok=True)

clips = sorted(clips_dir.glob("*.mp4"), key=lambda p: p.stat().st_mtime)
if len(clips) < 4:
    print(f"Found {len(clips)}/4 clips in {clips_dir}. Download all 4 v2 clips first.")
    sys.exit(1)

print("Stitching v2 clips in order:")
for i, c in enumerate(clips[:4], 1):
    print(f"  Shot {i}: {c.name} ({c.stat().st_size/1048576:.2f} MB)")

ff = imageio_ffmpeg.get_ffmpeg_exe()
# Target total = 32.52s with three 0.30s smooth xfade cross-dissolves:
# sum(durs) - 3 * 0.30 = 32.52 => sum(durs) = 33.42s
durs = [8.35, 8.35, 8.15, 8.57]
speeds = [1.20, 1.20, 1.23, 1.17]
fade = 0.30

tmp_parts = []
for idx, (clip, d, spd) in enumerate(zip(clips[:4], durs, speeds), 1):
    part = clips_dir / f"_v2_norm_{idx}.mp4"
    vf = (
        f"setpts=PTS/{spd:.3f},"
        "scale=1920:1080:force_original_aspect_ratio=increase,"
        "crop=1920:1080,fps=30,format=yuv420p"
    )
    subprocess.run([
        ff, "-y", "-i", str(clip), "-t", f"{d:.2f}",
        "-vf", vf, "-an", "-c:v", "libx264", "-preset", "veryfast", "-crf", "17",
        str(part)
    ], check=True)
    tmp_parts.append(part)

o1 = durs[0] - fade
o2 = o1 + durs[1] - fade
o3 = o2 + durs[2] - fade

filter_complex = (
    f"[0:v][1:v]xfade=transition=fade:duration={fade}:offset={o1:.2f}[v01];"
    f"[v01][2:v]xfade=transition=fade:duration={fade}:offset={o2:.2f}[v012];"
    f"[v012][3:v]xfade=transition=fade:duration={fade}:offset={o3:.2f}[vout]"
)

subprocess.run([
    ff, "-y",
    "-i", str(tmp_parts[0]), "-i", str(tmp_parts[1]),
    "-i", str(tmp_parts[2]), "-i", str(tmp_parts[3]),
    "-i", str(audio_path),
    "-filter_complex", filter_complex,
    "-map", "[vout]", "-map", "4:a:0",
    "-c:v", "libx264", "-preset", "medium", "-crf", "18", "-pix_fmt", "yuv420p",
    "-c:a", "copy", "-shortest", "-movflags", "+faststart",
    str(out_mp4)
], check=True)

for p in tmp_parts:
    p.unlink(missing_ok=True)

print(f"DONE: {out_mp4} ({out_mp4.stat().st_size/1048576:.2f} MB)")


