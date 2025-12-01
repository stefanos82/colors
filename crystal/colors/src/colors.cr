module Colors
  VERSION = "0.1.0"

  FOREGROUND = 38
  BACKGROUND = 48
  INITIAL = 0
  FINAL = 255

  def self.color_range(start, daEnd, anyground)
    resetdefault = "\x1b[0m"
    resetwithspace = "%s " % resetdefault

    resetoutput = resetwithspace

    (start..daEnd).to_a { |color|
      if color % 16 == 0
          puts ""
      end

      if color == daEnd
          resetoutput = resetdefault
      end

      printf "\x1b[%d;5;%dm%3d%s", anyground, color, color, resetoutput
    }
  end

  puts "\x1b[1;39m#{INITIAL} to #{FINAL} Colors (FOREGROUND)\x1b[22;0m"
  self.color_range(INITIAL, FINAL, FOREGROUND)
  print "\n\n"

  puts "\x1b[1;39m#{INITIAL} to #{FINAL} Colors (BACKGROUND)\x1b[22;0m"
  self.color_range(INITIAL, FINAL, BACKGROUND)
  print "\n\n"
end
