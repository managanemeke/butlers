get-version command:
  #!/usr/bin/env nu
  let version = ({{command}} o+e>| str join) |
    parse --regex '(?P<v>[\d.]+)' |
    get v.0
  print $"{{command}}: ($version)"

