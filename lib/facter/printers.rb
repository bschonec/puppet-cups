Facter.add(:printers) do

  confine { Facter::Core::Execution.which('lpstat') }

  setcode do
    printers = {}

    output = Facter::Core::Execution.execute(
      'lpstat -p 2>/dev/null',
      timeout: 10,
      on_fail: ''
    )

    output.each_line do |line|
      if line =~ /^printer\s+(\S+)\s+is\s+(.+)$/
        printer_name = Regexp.last_match(1)
        printer_status = Regexp.last_match(2).strip

        printers[printer_name] = {
          'status' => printer_status
        }
      end
    end

    printers
  end
end
