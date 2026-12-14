set pagination off
set disassembly-flavor intel
break *checked
commands
  silent
  printf "i=%lu value=%u sum=%u\n", $rcx, $eax, $edx
  continue
end
break *sum_ready
commands
  silent
  printf "result=%u\n", *(unsigned short *)&result
  continue
end
