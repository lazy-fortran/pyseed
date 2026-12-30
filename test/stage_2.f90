! Py2, which CPython runs first. Then it translates itself and has to write the same
program stage_2
  use fortseed_language, only: test_stage
  use fortseed_tools, only: next_processor
  implicit none

  do while (next_processor())
    call test_stage('', 'py2', 'py2.py', 'py', 'python3 -B py2.py')
  end do
end program stage_2
