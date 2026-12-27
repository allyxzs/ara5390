# Command-line demo for ARA 5390 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5390"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5390.summary(lang)
puts Ara5390.privacy_note(lang)
puts
puts "== Ideas =="
Ara5390::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5390.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5390.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5390.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5390::Task.new("venue", true), Ara5390::Task.new("cake")]
guests = [Ara5390::Guest.new("Ana", 1, true), Ara5390::Guest.new("Bob", 1)]
moments = [Ara5390::Moment.new("19:00", "arrival"), Ara5390::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5390.tasks_done(tasks)}/#{tasks.size} (#{Ara5390.progress(Ara5390.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5390.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5390.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5390.budget_share(195.5, guests.size)}"
puts Ara5390.retrospective(moments, lang)
puts Ara5390.welcome("Allyson", lang)
