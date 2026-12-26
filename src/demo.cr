# Command-line demo for ARA 4445 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4445"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4445.summary(lang)
puts Ara4445.privacy_note(lang)
puts
puts "== Ideas =="
Ara4445::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4445.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4445.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4445.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4445::Task.new("venue", true), Ara4445::Task.new("cake")]
guests = [Ara4445::Guest.new("Ana", 1, true), Ara4445::Guest.new("Bob", 1)]
moments = [Ara4445::Moment.new("19:00", "arrival"), Ara4445::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4445.tasks_done(tasks)}/#{tasks.size} (#{Ara4445.progress(Ara4445.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4445.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4445.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4445.budget_share(195.5, guests.size)}"
puts Ara4445.retrospective(moments, lang)
puts Ara4445.welcome("Allyson", lang)
