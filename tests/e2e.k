import std;
import office_epub from "..";

fn main() {
    let r = office_epub::list_chapters("application/epub+zip", "<spine><itemref id=\"c1\"/><itemref id=\"c2\"/></spine>");
    assert(r.ok && r.chapters == 2);

    let bad_m = office_epub::list_chapters("text/plain", "<itemref/>");
    assert(!bad_m.ok && bad_m.rc == 1);
    assert(office_epub::epub_diagnostic(bad_m.rc) == "invalid_epub_mimetype");

    let empty = office_epub::list_chapters("application/epub+zip", "<spine/>");
    assert(!empty.ok && empty.rc == 2);
    assert(office_epub::epub_diagnostic(0) == "ok");
    assert(office_epub::epub_diagnostic(1) == "invalid_epub_mimetype");
    assert(office_epub::epub_diagnostic(2) == "empty_epub_spine");
    assert(office_epub::epub_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
