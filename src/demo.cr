# Command-line demo for ARA 5282 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5282"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5282.summary(lang)
puts Ara5282.privacy_note(lang)
puts
puts "== Ideas =="
Ara5282::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5282.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5282.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5282.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5282::Task.new("venue", true), Ara5282::Task.new("cake")]
guests = [Ara5282::Guest.new("Ana", 1, true), Ara5282::Guest.new("Bob", 1)]
moments = [Ara5282::Moment.new("19:00", "arrival"), Ara5282::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5282.tasks_done(tasks)}/#{tasks.size} (#{Ara5282.progress(Ara5282.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5282.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5282.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5282.budget_share(195.5, guests.size)}"
puts Ara5282.retrospective(moments, lang)
puts Ara5282.welcome("Allyson", lang)
