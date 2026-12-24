# Command-line demo for ARA 4005 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4005"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4005.summary(lang)
puts Ara4005.privacy_note(lang)
puts
puts "== Ideas =="
Ara4005::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4005.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4005.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4005.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4005::Task.new("venue", true), Ara4005::Task.new("cake")]
guests = [Ara4005::Guest.new("Ana", 1, true), Ara4005::Guest.new("Bob", 1)]
moments = [Ara4005::Moment.new("19:00", "arrival"), Ara4005::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4005.tasks_done(tasks)}/#{tasks.size} (#{Ara4005.progress(Ara4005.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4005.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4005.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4005.budget_share(195.5, guests.size)}"
puts Ara4005.retrospective(moments, lang)
puts Ara4005.welcome("Allyson", lang)
