from pathlib import Path

def cleanup_scratch():
    scratch = Path("scratch")
    if not scratch.exists():
        print("scratch/ does not exist.")
        return

    keep_names = {
        "stage5_before_30.png",
        "stage5_before_31.png",
        "stage5_after_30.png",
        "stage5_after_31.png"
    }

    deleted_count = 0
    deleted_bytes = 0
    kept_count = 0

    for p in scratch.rglob("*"):
        if p.is_file():
            if p.name in keep_names:
                kept_count += 1
                continue
            try:
                sz = p.stat().st_size
                p.unlink()
                deleted_count += 1
                deleted_bytes += sz
            except Exception as e:
                print(f"Error removing {p}: {e}")

    # Remove empty subdirectories
    for d in sorted(scratch.rglob("*"), reverse=True):
        if d.is_dir() and not any(d.iterdir()):
            try:
                d.rmdir()
            except Exception:
                pass

    print(f"Scratch Cleanup Done:")
    print(f"  Files deleted: {deleted_count}")
    print(f"  Space freed: {deleted_bytes / (1024*1024):.2f} MB")
    print(f"  Files kept: {kept_count}")

if __name__ == "__main__":
    cleanup_scratch()

