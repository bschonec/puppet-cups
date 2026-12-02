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
        printer_state = Regexp.last_match(2).strip
        printer_enabled = Regexp.last_match(4).strip

        printers[printer_name] = {
          'state' => printer_state,
          'enabled' => printer_enabled, 
        }
      end
    end

    printers
  end
end
