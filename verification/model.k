import std;
import office_epub from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for m_ok in 0..2 {
        for s_i in 0..4 {
            let mime: const u8[:] = if m_ok == 1 { "application/epub+zip" } else { "application/zip" };
            let sp:   const u8[:] = if s_i == 0 { "" }
                else if s_i == 1 { "<spine/>" }
                else if s_i == 2 { "<itemref/>" }
                else { "<itemref/><itemref/><itemref/>" };
            let ech = if s_i == 2 { 1 } else if s_i == 3 { 3 } else { 0 };
            let exp = m_ok == 1 && ech > 0;
            let r = office_epub::list_chapters(mime, sp);
            let post = if exp {
                r.rc == 0 && r.chapters == ech
            } else {
                r.rc > 0 && r.chapters == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    for k in 0..16 {
        let ok = (k % 2) == 0;
        let sp: const u8[:] = if ok { "<itemref/>" } else { "" };
        let r = office_epub::list_chapters("application/epub+zip", sp);
        law(idx, ok, r.ok, if ok { r.chapters == 1 } else { r.rc == 2 });
        idx += 1;
    }
}
