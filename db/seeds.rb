# Sample library so the app has something to show on first run.
# Run with: bin/rails db:seed (idempotent).

book = Book.find_or_create_by!(title: "The Hobbit") do |b|
  b.author = "J.R.R. Tolkien"
  b.year = 1937
  b.genres = "Fantasy, Adventure"
  b.themes = "Courage, Greed, Home"
  b.description = "Bilbo's there-and-back-again journey. Watch how he grows from comfort-loving hobbit to resourceful burglar."
end

party = book.chapters.find_or_create_by!(number: 1) do |c|
  c.title = "An Unexpected Party"
  c.description = "Gandalf and thirteen dwarves descend on Bilbo's home and rope him into their quest."
end

riddles = book.chapters.find_or_create_by!(number: 5) do |c|
  c.title = "Riddles in the Dark"
  c.description = "Bilbo meets Gollum, wins the ring, and escapes the riddle game."
end

bilbo = book.characters.find_or_create_by!(name: "Bilbo Baggins") do |c|
  c.role = "Protagonist"
  c.description = "A hobbit who values comfort but discovers his courage and cunning."
end

gandalf = book.characters.find_or_create_by!(name: "Gandalf") do |c|
  c.role = "Wizard"
  c.description = "Sets the quest in motion and appears at crucial moments."
end

book.characters.find_or_create_by!(name: "Smaug") do |c|
  c.role = "Antagonist"
  c.description = "The dragon hoarding the dwarves' treasure under the Lonely Mountain."
end

# Who appears in which chapter, and what they do there.
appearance = party.chapter_characters.find_or_create_by!(character: bilbo) do |cc|
  cc.status = "introduced"
  cc.summary = "Reluctant host; signs on as the company's burglar."
end
party.chapter_characters.find_or_create_by!(character: gandalf) do |cc|
  cc.status = "present"
  cc.summary = "Orchestrates the gathering and vouches for Bilbo."
end
riddles.chapter_characters.find_or_create_by!(character: bilbo) do |cc|
  cc.status = "present"
  cc.summary = "Outwits Gollum and pockets the ring."
end

# Polymorphic notes attach to chapters, characters, and appearances alike.
riddles.notes.find_or_create_by!(body: "First appearance of the One Ring — keep an eye on how it affects Bilbo.")
bilbo.notes.find_or_create_by!(body: "Track his arc from timid to brave across the chapters.")
appearance.notes.find_or_create_by!(body: "Note his hesitation here vs. his boldness later.")

# Locations (book-scoped, linked to chapters).
bag_end = book.locations.find_or_create_by!(name: "Bag End") { |l| l.description = "Bilbo's hobbit-hole in the Shire." }
goblin_caves = book.locations.find_or_create_by!(name: "Misty Mountains") { |l| l.description = "Goblin tunnels beneath the peaks." }
ChapterLocation.find_or_create_by!(chapter: party, location: bag_end)
ChapterLocation.find_or_create_by!(chapter: riddles, location: goblin_caves)

# Timelines — events hang off a book, chapter, or character.
book.events.find_or_create_by!(title: "The company sets out from Hobbiton") { |e| e.location = bag_end }
riddles.events.find_or_create_by!(title: "Bilbo finds the ring") { |e| e.location = goblin_caves }
riddles.events.find_or_create_by!(title: "The riddle contest with Gollum") { |e| e.location = goblin_caves }
bilbo.events.find_or_create_by!(title: "Bilbo discovers his courage")

# Character relationships (directional, with a kind).
bilbo.character_relationships.find_or_create_by!(related_character: gandalf, kind: "mentor") do |r|
  r.description = "Gandalf nudges Bilbo toward adventure."
end

puts "Seeded #{Book.count} book(s), #{Chapter.count} chapter(s), #{Character.count} character(s), " \
     "#{Location.count} location(s), #{Event.count} event(s), #{CharacterRelationship.count} relationship(s), #{Note.count} note(s)."
