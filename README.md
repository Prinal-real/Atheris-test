# Forensic Atheris

Atheris-hardened forensic extractor:
- E01 → RAW (libewf/ewfexport)
- NTFS parsing (pytsk3)
- File extraction + NTFS system artifacts ($MFT, $LogFile, $UsnJrnl, $Bitmap)
- Timeline (SQLite + CSV)
- Basic classification (extension + libmagic)
- Reports (Excel/CSV)
- Dockerized + CI + Atheris fuzz harness

See project documentation for usage instructions.
