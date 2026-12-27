# Command-line demo for ARA 5490 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5490"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5490.summary(lang)
puts Ara5490.privacy_note(lang)
puts
puts "== Ideas =="
Ara5490::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5490.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5490.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5490.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5490::Task.new("venue", true), Ara5490::Task.new("cake")]
guests = [Ara5490::Guest.new("Ana", 1, true), Ara5490::Guest.new("Bob", 1)]
moments = [Ara5490::Moment.new("19:00", "arrival"), Ara5490::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5490.tasks_done(tasks)}/#{tasks.size} (#{Ara5490.progress(Ara5490.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5490.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5490.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5490.budget_share(195.5, guests.size)}"
puts Ara5490.retrospective(moments, lang)
puts Ara5490.welcome("Allyson", lang)
