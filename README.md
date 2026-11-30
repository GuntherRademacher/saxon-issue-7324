# saxon-issue-7324

Reproduction of alternate `doc()` calls failing to resolve the XHTML DTD locally with Saxon-HE 13.1 and XML Resolver 6.1.0 including the data JAR.

The workflow downloads and extracts Saxon-HE and runs `repro.xq` twice with a dead HTTP proxy.

Both runs enable `-Dxml.catalog.loggerLogLevel=debug`, as requested. The second run also sets `-Dxml.catalog.alwaysResolve=false`.

All four documents should succeed. The result is `OK, FAIL, OK, FAIL` in the first run, and `OK, OK, OK, OK` in the second.

The workflow uploads the results as an artifact even on failure. `default.txt` and `workaround.txt` contain the short results, `debug-default.txt` and `debug-workaround.txt` contain the resolver traces.
