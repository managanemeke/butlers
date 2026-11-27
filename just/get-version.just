get-version command:
  @{{command}} | \
    parse --regex '(?P<v>[\d.]+)' | \
    get v.0

