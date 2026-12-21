namespace office_epub;

import std;
import .internal.office_epub_core;

struct EpubSpine {
    ok:       bool = false,
    rc:       i64  = 0,
    chapters: i64  = 0,
}

inline fn epub_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_epub_mimetype"; }
    if rc == 2 { return "empty_epub_spine"; }
    return "unknown_error";
}

inline fn list_chapters(mimetype: const u8[:], spine_xml: const u8[:]) -> EpubSpine {
    if mimetype != "application/epub+zip" {
        return EpubSpine { ok: false, rc: 1, .. };
    }
    var chapters: i64 = 0;
    for i in 0..spine_xml.len {
        if office_epub_core::match_at(spine_xml, i, "<itemref") {
            chapters += 1;
        }
    }
    if chapters == 0 {
        return EpubSpine { ok: false, rc: 2, .. };
    }
    return EpubSpine { ok: true, rc: 0, chapters: chapters };
}
