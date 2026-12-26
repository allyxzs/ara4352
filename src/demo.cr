# Command-line demo for ARA 4352 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4352"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4352.summary(lang)
puts Ara4352.privacy_note(lang)
puts
puts "== Ideas =="
Ara4352::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4352.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4352.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4352.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4352::Task.new("venue", true), Ara4352::Task.new("cake")]
guests = [Ara4352::Guest.new("Ana", 1, true), Ara4352::Guest.new("Bob", 1)]
moments = [Ara4352::Moment.new("19:00", "arrival"), Ara4352::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4352.tasks_done(tasks)}/#{tasks.size} (#{Ara4352.progress(Ara4352.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4352.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4352.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4352.budget_share(195.5, guests.size)}"
puts Ara4352.retrospective(moments, lang)
puts Ara4352.welcome("Allyson", lang)
