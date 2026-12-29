# Desk reader

Run ./reader open from this directory. The demo shelf is already indexed.
Use ./reader open --fresh for a never-opened book. Both are local and
disposable. This release exposes the same event stream to the desktop app
and the command line. The desktop app displays the first page when it
receives page-ready. The index team reports that both modes emit a progress
callback reaching 100%. The optional debug build is outside this release.
