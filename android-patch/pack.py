import sys, zipfile
src, dex, out = sys.argv[1:4]
zin = zipfile.ZipFile(src)
with zipfile.ZipFile(out, "w") as zout:
    for info in zin.infolist():
        if info.filename.startswith("META-INF/"):
            continue
        data = open(dex, "rb").read() if info.filename == "classes.dex" else zin.read(info.filename)
        zi = zipfile.ZipInfo(info.filename, date_time=(1980, 1, 1, 0, 0, 0))
        zi.external_attr = info.external_attr
        if info.compress_type == zipfile.ZIP_STORED:
            zi.compress_type = zipfile.ZIP_STORED
            # pad the local header's extra field so the data starts on a 4-byte boundary
            header_len = 30 + len(zi.filename.encode())
            pad = (4 - (zout.fp.tell() + header_len) % 4) % 4
            zi.extra = b"\x00" * pad
        else:
            zi.compress_type = zipfile.ZIP_DEFLATED
        zout.writestr(zi, data)
print("packed", out)
