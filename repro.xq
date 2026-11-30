declare option output:method "text";
string-join(
  for $f in ('a.xhtml', 'b.xhtml', 'c.xhtml', 'd.xhtml')
  return try {
    doc($f)//x,
    $f || ': OK'
  } catch * {
    $f || ': FAIL ' || $err:code || ' ' || $err:description
  },
  "&#xA;"
)
