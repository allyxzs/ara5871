# Command-line demo for ARA 5871 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5871"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5871.summary(lang)
puts Ara5871::FUNC[lang]
puts Ara5871.privacy_note(lang)
puts
puts "== Ideas =="
Ara5871::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5871.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5871.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5871.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5871.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5871.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5871.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5871.bortle_label(4, lang)}"
tasks = [Ara5871::Task.new("targets", true), Ara5871::Task.new("gear")]
records = [Ara5871::Record.new("Orion", 1, true), Ara5871::Record.new("Crux", 1)]
moments = [Ara5871::Moment.new("21:00", "start"), Ara5871::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5871.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5871.checked_count(records)}/#{records.size}"
puts Ara5871.retrospective(moments, lang)
