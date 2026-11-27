get-version command:
  @{{command}} o+e>| \
    parse --regex '(?P<v>[\d.]+)' | \
    get v.0

