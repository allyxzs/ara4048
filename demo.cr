# Command-line demo for ARA 4048 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4048"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4048.summary(lang)
puts Ara4048.privacy_note(lang)
puts
puts "== Ideas =="
Ara4048::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4048.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4048.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4048.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4048::Task.new("venue", true), Ara4048::Task.new("cake")]
guests = [Ara4048::Guest.new("Ana", 1, true), Ara4048::Guest.new("Bob", 1)]
moments = [Ara4048::Moment.new("19:00", "arrival"), Ara4048::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4048.tasks_done(tasks)}/#{tasks.size} (#{Ara4048.progress(Ara4048.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4048.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4048.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4048.budget_share(195.5, guests.size)}"
puts Ara4048.retrospective(moments, lang)
puts Ara4048.welcome("Allyson", lang)
