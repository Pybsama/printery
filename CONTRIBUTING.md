# Contributing to Printery

Thank you for helping! Printery was started by Deepankar Kotnala as a contribution to the photographers' community, and everyone is welcome.

- **Found a bug or miss something?** [Open an issue](https://github.com/deepankarkotnala/printery/issues). Say which Mac and which macOS version you use, and what you did.
- **Please don't attach private photos.** A drawn or free picture that shows the same problem is ideal. Photos can carry the place they were taken.
- **Want to change the code?** Read [docs/DEVELOPING.md](docs/DEVELOPING.md), run the tests, and open a pull request. For anything big, such as the Windows version, open an issue first so we can agree on the way.

## Where help is most useful

| | What | Where to start |
|---|---|---|
| **Your printer** | Try Printery with a printer other than the L8050 and tell us how it went | [Printer report](https://github.com/deepankarkotnala/printery/issues/new?template=printer_report.yml) |
| **Fixes for your printer** | If something is off, `dry_run` shows what would be sent without printing it | `core/src/epson.rs`, `core/src/ppd.rs` |
| **Windows: printing** | A counterpart for the part that talks to the Mac's print system | `core/src/cups.rs` |
| **Windows: HEIC and RAW** | Opening these files is left to macOS so far | `core/src/imaging.rs` |
| **Other languages** | The interface is English only. It first needs a way to swap its texts | `ui/app.js`, `ui/index.html` |

Smaller tasks carry the label [good first issue](https://github.com/deepankarkotnala/printery/labels/good%20first%20issue). Not sure where to begin? Open an issue and ask.

By contributing you agree that your work is published under the project's licence, the GNU GPL v3 or later.
