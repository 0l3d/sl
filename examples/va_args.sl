use("io")

def sum -> ... then
  var sumt = 0
  var i = 0
  while $i < _va_count() then
    $sumt = $sumt + _va_get($i)
    $i = $i + 1
  end
  return $sumt
end

io.print(sum(10, 20, 30, 40, 50, 60, 70))
