set pagination off
set disassembly-flavor intel
break *diagonals
commands
  silent
  set $base = $rsi
  printf "n=%lu\n", $rdi
  x/9dw $base
  continue
end
break *stored
commands
  silent
  printf "i=%lu j=%lu side=%lu cell=%d\n", $rcx, $rdx, $r8, *(int *)$rsi
  if $rcx == 2 && $rdx == 2
    x/9dw $base
  end
  continue
end
