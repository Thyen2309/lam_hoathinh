import subprocess
from pathlib import Path
import imageio_ffmpeg

base = Path(r"D:\video _tools\video_chonay\aivideo")
clips_dir = base / "scenes" / "voxel_30s"
audio_path = base / "scenes" / "miniworld_ep01_30s" / "master_audio.m4a"
out_mp4 = base / "san_pham" / "miniworld_voxel_30s.mp4"
out_mp4.parent.mkdir(parents=True, exist_ok=True)

# Verified exact story order (matching Mini World narration timestamps)
# Speed-ramped gently (~1.23x) so full 10s of action packs snugly with brisk energetic pacing!
plan = [
    ("gemini_generated_video_3042982d.mp4", 8.10, 1.24),  # Shot 1: Forest Sprint (00:00 -> 08:10)
    ("gemini_generated_video_afde773a.mp4", 8.10, 1.24),  # Shot 2: Golden Meadow Map (08:10 -> 16:20)
    ("gemini_generated_video_d1b4baf5.mp4", 7.90, 1.27),  # Shot 3: Night Desert Shrine (16:20 -> 24:10)
    ("gemini_generated_video_53f46556.mp4", 8.42, 1.19),  # Shot 4: Floating Sky Island & Chop (24:10 -> 32:52)
]

ff = imageio_ffmpeg.get_ffmpeg_exe()
tmp_parts = []
for idx, (fname, target_dur, speed) in enumerate(plan, 1):
    clip = clips_dir / fname
    assert clip.exists(), f"Missing {clip}"
    part = clips_dir / f"_norm_{idx}.mp4"
    vf = (
        f"setpts=PTS/{speed:.3f},"
        "scale=1920:1080:force_original_aspect_ratio=increase,"
        "crop=1920:1080,fps=30,format=yuv420p"
    )
    cmd = [
        ff, "-y", "-i", str(clip), "-t", f"{target_dur:.2f}",
        "-vf", vf,
        "-an", "-c:v", "libx264", "-preset", "veryfast", "-crf", "18",
        str(part)
    ]
    subprocess.run(cmd, check=True)
    tmp_parts.append(part)

concat_txt = clips_dir / "_concat.txt"
concat_txt.write_text("\n".join(f"file '{p.name}'" for p in tmp_parts), encoding="utf-8")

cmd_final = [
    ff, "-y", "-f", "concat", "-safe", "0", "-i", str(concat_txt),
    "-i", str(audio_path),
    "-map", "0:v:0", "-map", "1:a:0",
    "-c:v", "copy", "-c:a", "copy", "-shortest", "-movflags", "+faststart",
    str(out_mp4)
]
subprocess.run(cmd_final, check=True)

for p in tmp_parts:
    p.unlink(missing_ok=True)
concat_txt.unlink(missing_ok=True)
for t in clips_dir.glob("_thumb_*.jpg"):
    t.unlink(missing_ok=True)

print(f"DONE: {out_mp4} ({out_mp4.stat().st_size/1048576:.2f} MB)")
