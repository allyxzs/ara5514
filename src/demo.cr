# Command-line demo for ARA 5514 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5514"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5514.summary(lang)
puts Ara5514.privacy_note(lang)
puts
puts "== Ideas =="
Ara5514::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5514.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5514.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5514.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5514::Task.new("venue", true), Ara5514::Task.new("cake")]
guests = [Ara5514::Guest.new("Ana", 1, true), Ara5514::Guest.new("Bob", 1)]
moments = [Ara5514::Moment.new("19:00", "arrival"), Ara5514::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5514.tasks_done(tasks)}/#{tasks.size} (#{Ara5514.progress(Ara5514.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5514.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5514.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5514.budget_share(195.5, guests.size)}"
puts Ara5514.retrospective(moments, lang)
puts Ara5514.welcome("Allyson", lang)
