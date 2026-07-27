# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

projects_data = [
  {
    slug: "tablrr",
    title: "Tablrr",
    description: "Rails 8 SaaS for restaurant reservations and menu management. Multi-tenant, with a slot-based availability engine, live floor management over Turbo Streams, AI menu extraction, and two MCP servers written from scratch so external AI agents can run the restaurant as a tool.",
    project_url: "https://tablrr.com",
    technologies: "Rails 8, Hotwire, Turbo Streams, Tailwind 4, PostgreSQL, Solid Queue, Solid Cache, Redis, Stripe, MCP, RubyLLM, Kamal",
    role: "Co-founder & Engineer",
    key_features: <<~TEXT.strip,
      Two MCP servers written from scratch rather than pulled from a library — one for restaurant owners (25 tools), one for diners (8 tools) — including the tool registry, token auth, repeat-request protection, audit logging, and stripping personal data out of logs
      Availability engine working in 15-minute slots, resolving conflicts across tables that can be combined, honouring blackout periods, and locking rows so two people can't be seated at the same table
      Live floor management over Turbo Streams for walk-ins, arrivals and departures, built so each action sends exactly one update
      Multi-tenant across 66 tables, with access controlled by restaurant membership across five staff roles
      Guest records with VIP levels, allergy tracking, phone-based deduplication, a permanent consent history, and GDPR deletion that stays reversible for 30 days
      AI menu extraction from PDFs and images, forced to answer in a fixed shape, tagging allergens only where the menu marks them explicitly — never guessed from ingredients
      Guest segmentation rules (visits, last visit, birthday, VIP level, no-shows) turned into database queries to target email campaigns
      Stripe billing (subscription and lifetime), passwordless email-code login and Google sign-in
      595 spec files / ~5,800 test examples, plus Sentry error tracking and rate limiting
    TEXT
    highlights: "The largest of the products at ~104k lines of Ruby: multi-tenant SaaS with an MCP layer written from scratch rather than pulled from a library, careful handling of personal data, and a ~5,800-example test suite.",
    featured: true,
    position: 0,
    match_titles: ["Tablrr", "tablrr"]
  },
  {
    slug: "tripr",
    title: "Tripr",
    description: "AI-powered travel itinerary builder. A multi-model LLM pipeline generates, fact-checks, and ranks attractions, then a constraint-based scheduler packs them into day timelines respecting meal windows, travel time, and capacity budgets.",
    project_url: "https://triprr.app",
    technologies: "Rails 8, Hotwire, Tailwind, PostgreSQL, RubyLLM (Gemini 3.1, DeepSeek V4, GPT-5 Mini), Apify, Solid Queue, Cloudflare R2, Kamal",
    role: "Co-founder & Engineer",
    key_features: <<~TEXT.strip,
      Each step of the pipeline routed to a different model: Gemini 3.1 Pro writes the suggestions, DeepSeek V4 Pro checks them as a deliberately sceptical fact-checker, GPT-5 Mini ranks them in batches, and a cheap Gemini model rewrites the descriptions
      The generation and ranking steps are forced to answer in a fixed shape, so a malformed or invented result can't reach the user; the fact-checker retries a bounded number of times instead
      Day scheduler that respects meal windows (a hard cut-off for lunch, a set dinner start), the travel time between two points, and how much a single day can realistically hold
      When a day won't fit, it anchors the plan on the strongest attraction, widens its search radius step by step, then rebalances and retries before dropping anything
      Pluggable data sources — Agoda files, Google Places via Apify, and direct partner feeds — each behind a common interface
      Failures are recorded per source, so one bad provider finishes the run with errors noted instead of killing it
      Trips can be built without an account and later claimed by one, keeping the same record and its share link
      Photos stored on Cloudflare R2
    TEXT
    highlights: "Multi-model LLM orchestration where each step is routed to the cheapest model that can do it, backed by a real constraint solver and a pluggable ingestion layer. ~38k lines of Ruby, ~1,950 test examples.",
    featured: true,
    position: 1,
    match_titles: ["Tripr", "tripr"]
  },
  {
    slug: "applytrack",
    title: "ApplyTrack",
    description: "Rails 8 job application tracker shipped as a web app plus a Chrome extension, both served by one backend. Its AI assistant doesn't just answer — it calls tools to build applications from a LinkedIn URL, score how well a CV matches a job, and write the cover letter.",
    project_url: "https://applytrack.site",
    technologies: "Rails 8, Hotwire, Turbo Streams, Tailwind, PostgreSQL, Devise, RubyLLM, Chrome Extension (Manifest V3), Adzuna, JSearch, Remotive, Stripe, Kamal",
    role: "Co-founder & Engineer",
    key_features: <<~TEXT.strip,
      AI chat that can actually act, through 12 tools it decides to call itself — with the calls saved across turns so the conversation keeps its state, and limited by the user's plan
      Those tools include: build an application from a LinkedIn URL, score how well the CV matches a job, work out whether a role is genuinely remote, and write or revise a cover letter
      LinkedIn reader that recognises the same job across the different URL shapes LinkedIn uses, cached for a day to avoid refetching
      Tailored CV generator that rewrites the CV for a specific role, renders it to PDF, attaches it to the application, and reports progress live
      Interview practice that runs a back-and-forth conversation with the AI, streaming progress and a score as it goes
      Job search that queries Adzuna, JSearch and Remotive together, normalising salary and remote status into one shape, with caching per source
      Chrome extension (Manifest V3) that talks to the same Rails backend directly from LinkedIn job pages
    TEXT
    highlights: "Two surfaces off one codebase — a Rails web app and a Chrome extension that injects into LinkedIn job pages — with an AI assistant that acts through tools rather than just replying.",
    featured: true,
    position: 2,
    match_titles: ["ApplyTrack", "applytrack", "applytrack - ai-powered job application tracker", "ApplyTrack - AI-Powered Job Application Tracker"]
  },
  {
    slug: "skillpro-for-universities",
    title: "SkillPro for Universities",
    description: "White-labelled, multi-tenant platform where universities run AI skill assessments across their courses. An AI examiner holds a real conversation with each student, grades them against a taxonomy built from the professor's own course materials, and hands the instructor per-subskill analytics and CSV exports.",
    project_url: nil,
    technologies: "Rails 8, Hotwire, Turbo Streams, PostgreSQL, OpenAI, Structured Outputs, Solid Queue, Active Storage, Kamal",
    role: "Co-founder & Engineer",
    key_features: <<~TEXT.strip,
      AI examiner that holds a real back-and-forth with the student, carrying the whole conversation forward each turn and streaming its replies live
      The examiner is forced to answer in a fixed shape with a closed set of verdicts, so its decisions stay consistent and can be graded automatically
      Professors upload their own course materials (PDF, PPTX, DOCX); the text is extracted, summarised and fed into the examiner's prompt so students are assessed on what was actually taught
      From those materials the system derives a sub-skill taxonomy, then grades every finished assessment against it
      Proficiency scored 0-500 and broken down per sub-skill, alongside progress and six signals on how the student engaged
      A private write-up for the instructor the student never sees, plus per-class analytics — score spread, completion, retake improvement — each written as a single query to avoid N+1s
      Each university gets its own subdomain, students on one and instructors on another, with membership checked on every request, unknown subdomains sent back to the main site, and staff redirected to the right one automatically
      Per-tenant feature switches and white-labelling held in a settings column, down to whether a group is called a "Class" or a "Module"
      Passwordless email-code login with cooldowns and lockout, and invites that fail closed when an email isn't on the allowlist
      Instructor CSV exports at two levels: results per student, and every individual attempt including the ones never started
    TEXT
    highlights: "A B2B product built inside an existing Rails codebase without forking it — subdomain tenancy and per-tenant branding let one deployment serve both. Live for a university pilot tenant.",
    featured: true,
    position: 3,
    match_titles: ["SkillPro for Universities", "skillpro for universities", "SkillPro", "skillpro"]
  },
  {
    slug: "cost-of-dubai",
    title: "Cost of Dubai",
    description: "Relocation calculator for Dubai. Works out what a household would actually spend each month and how much cash it needs to land safely, then turns both into a single verdict on whether the move adds up.",
    project_url: "https://costofdubai.com",
    technologies: "Rails 8, Hotwire (Turbo + Stimulus), Tailwind, PostgreSQL, Solid Queue/Cache/Cable, Kamal",
    role: "Engineer — end-to-end",
    key_features: <<~TEXT.strip,
      Monthly budget across 10 expense categories (rent, utilities, district cooling, groceries, eating out, transport, childcare, gym, nights out, phone) plus a percentage buffer row, with categories appearing conditionally based on household setup
      Arrival runway analysis computing how many months a household survives given the opening-rent cheque frequency (1/2/4/6/12 per year), modelling the rent-free months the first cheque buys before full burn begins
      Upfront arrival costs modelled separately: first cheque, security deposit, agent fee, DEWA deposit, furniture, visa, and buffer
      ActiveModel input layer (no DB table) with conditional validators keyed on transport mode and whether bills are included
      Four-tier verdict scoring from "Dubai is calling" to "Over budget", with percentage savings interpolated into each result
      Currency display across 7 currencies via configurable static rates
    TEXT
    highlights: "A focused build turning messy relocation maths — cheque-frequency runway, conditional budgets, upfront costs — into a single clear verdict. Rails 8 + Hotwire, deployed via Kamal.",
    featured: false,
    position: 11,
    match_titles: ["Cost of Dubai", "cost of dubai", "costofdubai"]
  },
  {
    slug: "wishly",
    title: "Wishly",
    description: "A social wishlist app where you paste a product link and the item fills itself in — the page is fetched as clean text, then read by a model that has to answer in a fixed shape: title, description, price, currency, image, categories. Items copied from someone else's list keep a reference back to the original, so whoever added it first still gets the credit.",
    project_url: "https://wishly.space",
    technologies: "Rails 8, Ruby 3.3, PostgreSQL, RubyLLM (OpenAI), Jina Reader API, Solid Queue, Devise, Stripe (Pay), Stimulus, Tailwind, Kamal",
    role: "Engineer — end-to-end",
    key_features: <<~TEXT.strip,
      Paste a product URL and the item is built for you: the page is fetched as clean text, then read by a model that has to return a fixed set of fields — and has to say why when a page isn't a product page, instead of inventing one
      Suggested categories are matched against the categories that already exist, rather than creating a new one for every wording
      The import runs as a background job, so the page comes straight back and the item appears once it's done
      Copying an item from someone else's wishlist keeps a link to the original all the way back to the person who added it first, notifies them, and warns you if you already have the same thing
      Follow other people, see their public lists in a feed, and share a list by its own public URL — private lists stay hidden
      Image links are re-checked in the background and quietly marked dead when they stop resolving, so lists don't fill up with broken images
    TEXT
    highlights: "Structured extraction with an explicit \"this isn't a product page\" answer, and a copy chain that tracks an item back to whoever added it first.",
    featured: false,
    position: 12,
    match_titles: ["Wishly", "wishly", "wishly - social wishlist platform"]
  }
]

seeded_ids = []

projects_data.each do |attrs|
  match_titles = attrs.delete(:match_titles)

  # Find by slug, project_url, or any historical title match — so re-running the seed
  # consolidates legacy records instead of creating duplicates.
  existing = Project.where(slug: attrs[:slug]).first
  existing ||= Project.where(project_url: attrs[:project_url]).first if attrs[:project_url].present?
  existing ||= Project.where("LOWER(title) IN (?)", match_titles.map(&:downcase)).first if match_titles.present?

  project = existing || Project.new
  project.assign_attributes(attrs)
  project.save!

  seeded_ids << project.id

  # Attach the screenshots shipped in public/project-shots/. Files are named
  # {slug}-1.png, {slug}-2.png, ... and attached in that order: the first becomes the
  # card thumbnail, the rest fill the "ls screenshots/" gallery on the detail page.
  # Active Storage blobs live in the database + storage volume, not in git, so a fresh
  # production deploy has no images until this runs. Re-running is cheap: if the set of
  # checksums already matches, nothing is re-uploaded.
  shots = Dir.glob(Rails.root.join("public", "project-shots", "#{project.slug}-*.webp"))
             .sort_by { |f| f[/-(\d+)-/, 1].to_i }
  image_note = ""
  if shots.any?
    want = shots.map { |f| Digest::MD5.base64digest(File.read(f)) }
    have = project.images.map(&:checksum)
    if want != have
      project.images.purge
      shots.each do |f|
        project.images.attach(
          io: File.open(f), filename: File.basename(f), content_type: "image/webp"
        )
      end
      image_note = " [#{shots.size} image#{'s' if shots.size != 1} attached]"
    end
  end

  puts "#{project.featured? ? '★' : '·'} #{project.title} (slug: #{project.slug})#{image_note}"
end

# Remove any leftover legacy projects. Keyed on the ids actually saved above, not on the
# slugs declared here — the model regenerates the slug from the title, so a declared slug
# that doesn't match `title.parameterize` would otherwise delete the row it just created.
legacy = Project.where.not(id: seeded_ids)
if legacy.any?
  puts "\nRemoving #{legacy.count} legacy project(s):"
  legacy.each { |p| puts "  - #{p.title} (slug: #{p.slug})"; p.destroy }
end

puts "\nDone. #{Project.count} projects in DB (#{Project.featured.count} featured)."
