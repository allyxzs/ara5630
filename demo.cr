# Command-line demo for ARA 5630 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5630"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5630.summary(lang)
puts Ara5630.privacy_note(lang)
puts
puts "== Ideas =="
Ara5630::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5630.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5630.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5630.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5630::Task.new("venue", true), Ara5630::Task.new("cake")]
guests = [Ara5630::Guest.new("Ana", 1, true), Ara5630::Guest.new("Bob", 1)]
moments = [Ara5630::Moment.new("19:00", "arrival"), Ara5630::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5630.tasks_done(tasks)}/#{tasks.size} (#{Ara5630.progress(Ara5630.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5630.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5630.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5630.budget_share(195.5, guests.size)}"
puts Ara5630.retrospective(moments, lang)
puts Ara5630.welcome("Allyson", lang)
