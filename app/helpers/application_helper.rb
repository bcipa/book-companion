module ApplicationHelper
  STATUS_BADGE_COLORS = {
    "present" => "bg-emerald-100 text-emerald-800",
    "mentioned" => "bg-sky-100 text-sky-800",
    "introduced" => "bg-violet-100 text-violet-800",
    "died" => "bg-rose-100 text-rose-800",
    "departed" => "bg-amber-100 text-amber-800"
  }.freeze

  BOOK_STATUS_COLORS = {
    "reading" => "bg-amber-100 text-amber-800",
    "read" => "bg-emerald-100 text-emerald-800",
    "unread" => "bg-stone-200 text-stone-600"
  }.freeze

  def book_status_badge(book)
    colors = BOOK_STATUS_COLORS.fetch(book.status, "bg-stone-100 text-stone-700")
    content_tag :span, book.status.titleize,
                class: "rounded-full px-2.5 py-0.5 text-xs font-medium #{colors}"
  end

  # Pill badge for a ChapterCharacter status.
  def chapter_character_status_badge(chapter_character)
    colors = STATUS_BADGE_COLORS.fetch(chapter_character.status, "bg-stone-100 text-stone-700")
    content_tag :span, chapter_character.status.titleize,
                class: "rounded-full px-2.5 py-0.5 text-xs font-medium #{colors}"
  end

  # Notes styling/placeholder derived from the notable type, so views and the
  # NotesController stay in sync without passing extra locals around.
  def notes_compact?(notable)
    notable.is_a?(ChapterCharacter)
  end

  # The title portion of a chapter label for lists that already render the
  # number separately. Returns nil when the number alone is enough (blank title
  # but a number present), and a fallback only when there's nothing else to show.
  def chapter_title_label(chapter)
    chapter.title.presence || ("Untitled chapter" if chapter.number.blank?)
  end

  def note_placeholder(notable)
    case notable
    when Chapter then "An event or note for this chapter…"
    when ChapterCharacter then "Note about this appearance…"
    when Character then "A note about this character…"
    else "Add a note…"
    end
  end
end
