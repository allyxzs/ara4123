# Command-line demo for ARA 4123 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4123"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4123.summary(lang)
puts Ara4123.privacy_note(lang)
puts
puts "== Ideas =="
Ara4123::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4123.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4123.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4123.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4123::Task.new("venue", true), Ara4123::Task.new("cake")]
guests = [Ara4123::Guest.new("Ana", 1, true), Ara4123::Guest.new("Bob", 1)]
moments = [Ara4123::Moment.new("19:00", "arrival"), Ara4123::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4123.tasks_done(tasks)}/#{tasks.size} (#{Ara4123.progress(Ara4123.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4123.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4123.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4123.budget_share(195.5, guests.size)}"
puts Ara4123.retrospective(moments, lang)
puts Ara4123.welcome("Allyson", lang)
