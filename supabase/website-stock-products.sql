-- Website stock products: 49 products from the stock photos.
--
-- Before running this:
--   1. In Supabase, open Storage and create a bucket named website-stock. Make it public:
--      the site shows these photos to visitors who are not signed in.
--   2. Upload the WebP photos from the website-stock-webp folder in the project into the
--      top level of that bucket (no subfolder).
--   3. Replace YOUR-PROJECT-REF in the photo_base line below with your project reference
--      (the part before .supabase.co in the Project URL under Project Settings > API).
--
-- Then paste the whole file into Supabase > SQL Editor and run it. It is safe to run again:
-- a product whose slug already exists is left as it is.

do $$
declare
  photo_base constant text := 'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/website-stock/';
begin
  insert into public.products (name, slug, category_slug, short_description, description, wood_types, dimensions, price_note, image_urls, featured, published)
  values
  ('Panel Bed', 'panel-bed', 'beds', 'Wooden bed with a tall panelled headboard, shown with matching bedside tables.', '', '{}', null, null, array[photo_base || 'panel-bed-1.webp'], false, true),
  ('Carved Arch Bed', 'carved-arch-bed', 'beds', 'Dark wood bed with a carved arch headboard and footboard, shown with matching bedside tables.', '', '{}', null, null, array[photo_base || 'carved-arch-bed-1.webp'], false, true),
  ('Sukoon Cane Lounge Set', 'sukoon-cane-lounge-set', 'sofas', 'Cane lounge set with a three-seat sofa, two armchairs and a low table on wooden frames.', '', '{}', null, null, array[photo_base || 'sukoon-cane-lounge-set-1.webp'], false, true),
  ('Rattan Chair', 'rattan-chair', 'chairs-study-tables', 'Natural rattan seat in a wooden frame. Natural craftsmanship with a timeless look.', '', '{}', null, null, array[photo_base || 'rattan-chair-1.webp', photo_base || 'rattan-chair-2.webp'], false, true),
  ('Writing Desk', 'writing-desk', 'chairs-study-tables', 'Wooden writing desk with tapered legs and a lower shelf. Simple, functional and timeless.', '', '{}', '4 ft long', null, array[photo_base || 'writing-desk-1.webp'], false, true),
  ('Wall-Mount Fold-Down Desk', 'wall-mount-fold-down-desk', 'chairs-study-tables', 'Wall-mounted desk with a fold-down writing surface and open shelves above, for a compact study corner.', '', '{}', null, null, array[photo_base || 'wall-mount-fold-down-desk-1.webp'], false, true),
  ('Cross-Back Chair', 'cross-back-chair', 'chairs-study-tables', 'Carved wooden chair with a cross-back frame and a blue velvet seat.', '', '{}', null, null, array[photo_base || 'cross-back-chair-1.webp'], false, true),
  ('Trestle Dining Table', 'trestle-dining-table', 'dining-tables', 'Wooden dining table on an X-shaped base, shown with a cane-back bench and green cushion.', '', '{}', null, null, array[photo_base || 'trestle-dining-table-1.webp'], false, true),
  ('Carved Wooden Mirror', 'carved-wooden-mirror', 'mirrors-lamps-decor', 'Rectangular mirror in a deeply carved wooden frame with a warm, honey-brown finish.', '', '{}', null, null, array[photo_base || 'carved-wooden-mirror-1.webp'], false, true),
  ('Framed Wall Mirror', 'framed-wall-mirror', 'mirrors-lamps-decor', 'Wide mirror with a carved wooden border, shown above a charcoal wall shelf.', '', '{}', null, null, array[photo_base || 'framed-wall-mirror-1.webp'], false, true),
  ('Painted Border Mirror', 'painted-border-mirror', 'mirrors-lamps-decor', 'Mirror in a wooden frame with a painted border in red, green and gold tones.', '', '{}', null, null, array[photo_base || 'painted-border-mirror-1.webp'], false, true),
  ('Green Inlay Floor Mirror', 'green-inlay-floor-mirror', 'mirrors-lamps-decor', 'Tall mirror in a frame inlaid with green panels and a gold-toned border.', '', '{}', null, null, array[photo_base || 'green-inlay-floor-mirror-1.webp'], false, true),
  ('Full-Length Carved Mirror', 'full-length-carved-mirror', 'mirrors-lamps-decor', 'Full-length mirror in a carved wooden frame, finished with blue accent studs.', '', '{}', null, null, array[photo_base || 'full-length-carved-mirror-1.webp'], false, true),
  ('Painted Column Floor Lamp', 'painted-column-floor-lamp', 'mirrors-lamps-decor', 'Floor lamp with a painted wooden column in red and gold motifs and a white drum shade.', '', '{}', null, null, array[photo_base || 'painted-column-floor-lamp-1.webp'], false, true),
  ('Mosaic Column Floor Lamp', 'mosaic-column-floor-lamp', 'mirrors-lamps-decor', 'Floor lamp with a column inlaid in cream, yellow and black motifs, under a white drum shade.', '', '{}', null, null, array[photo_base || 'mosaic-column-floor-lamp-1.webp'], false, true),
  ('Carved Floor Lamp', 'carved-floor-lamp', 'mirrors-lamps-decor', 'Tall floor lamp with a carved dark wooden column and a white drum shade.', '', '{}', null, null, array[photo_base || 'carved-floor-lamp-1.webp'], false, true),
  ('X-Stand Floor Lamp', 'x-stand-floor-lamp', 'mirrors-lamps-decor', 'Floor lamp on a crossed dark wooden stand with a soft cream shade.', '', '{}', null, null, array[photo_base || 'x-stand-floor-lamp-1.webp'], false, true),
  ('Blue Tile Table Lamp', 'blue-tile-table-lamp', 'mirrors-lamps-decor', 'Table lamp with a dark wooden base inlaid with blue and white tile panels.', '', '{}', null, null, array[photo_base || 'blue-tile-table-lamp-1.webp'], false, true),
  ('Painted Folding Screen', 'painted-folding-screen', 'mirrors-lamps-decor', 'Five-panel folding screen with painted wooden panels in red, green and gold tile motifs.', '', '{}', null, null, array[photo_base || 'painted-folding-screen-1.webp'], false, true),
  ('Painted Tile Side Cabinet', 'painted-tile-side-cabinet', 'chests-consoles-side-tables', 'Wooden cabinet with a drawer over a door set with painted tile panels.', '', '{}', null, null, array[photo_base || 'painted-tile-side-cabinet-1.webp'], false, true),
  ('Cane-Top Coffee Table', 'cane-top-coffee-table', 'chests-consoles-side-tables', 'Low rectangular coffee table with a woven cane top set in a wooden frame.', '', '{}', null, null, array[photo_base || 'cane-top-coffee-table-1.webp', photo_base || 'cane-top-coffee-table-2.webp'], false, true),
  ('Cane-Top Side Table', 'cane-top-side-table', 'chests-consoles-side-tables', 'Square side table with a woven cane top and tapered wooden legs.', '', '{}', null, null, array[photo_base || 'cane-top-side-table-1.webp'], false, true),
  ('Jali Door Cabinet', 'jali-door-cabinet', 'chests-consoles-side-tables', 'Cabinet with carved lattice (jali) doors in a wooden frame, with a warm brown finish.', '', '{}', null, null, array[photo_base || 'jali-door-cabinet-1.webp'], false, true),
  ('Inlaid Coffee Table', 'inlaid-coffee-table', 'chests-consoles-side-tables', 'Long coffee table with a carved wooden frame and a green inlaid tray top.', '', '{}', null, null, array[photo_base || 'inlaid-coffee-table-1.webp'], false, true),
  ('Jali Panel Console', 'jali-panel-console', 'chests-consoles-side-tables', 'Low wooden console with carved jali lattice panels across the front.', '', '{}', null, null, array[photo_base || 'jali-panel-console-1.webp'], false, true),
  ('Velvet-Lined Storage Chest', 'velvet-lined-storage-chest', 'chests-consoles-side-tables', 'Wooden storage chest with a velvet-lined lid and carved panels inlaid with gold-toned details.', '', '{}', null, null, array[photo_base || 'velvet-lined-storage-chest-1.webp'], false, true),
  ('Blue Velvet Storage Bench', 'blue-velvet-storage-bench', 'chests-consoles-side-tables', 'Upholstered bench with a blue tufted seat and carved wooden panels with inlay.', '', '{}', null, null, array[photo_base || 'blue-velvet-storage-bench-1.webp'], false, true),
  ('Red Velvet Storage Bench', 'red-velvet-storage-bench', 'chests-consoles-side-tables', 'Upholstered bench with a red seat and carved front panels with inlaid patterns.', '', '{}', null, null, array[photo_base || 'red-velvet-storage-bench-1.webp'], false, true),
  ('Oval Coffee Table', 'oval-coffee-table', 'chests-consoles-side-tables', 'Oval wooden coffee table with a lower shelf and tapered legs.', '', '{}', null, null, array[photo_base || 'oval-coffee-table-1.webp'], false, true),
  ('Inlay Console Table', 'inlay-console-table', 'chests-consoles-side-tables', 'Long console table with a colourful inlaid top and a sculpted pedestal base.', '', '{}', null, null, array[photo_base || 'inlay-console-table-1.webp'], false, true),
  ('Carved Sideboard', 'carved-sideboard', 'chests-consoles-side-tables', 'Light wood sideboard with two drawers and carved arched doors with decorative knob fittings.', '', '{}', null, null, array[photo_base || 'carved-sideboard-1.webp'], false, true),
  ('Carved Dresser with Mirror', 'carved-dresser-with-mirror', 'chests-consoles-side-tables', 'Dark wood dresser with a framed mirror, four carved doors and round knob handles.', '', '{}', null, null, array[photo_base || 'carved-dresser-with-mirror-1.webp'], false, true),
  ('Kohistani Cabinet', 'kohistani-cabinet', 'chests-consoles-side-tables', 'Carved wooden cabinet with lattice-panelled doors and a carved panel above, in a warm honey finish.', '', '{}', null, null, array[photo_base || 'kohistani-cabinet-1.webp'], false, true),
  ('Inlaid Low Table', 'inlaid-low-table', 'chests-consoles-side-tables', 'Low wooden table with a carved frame, turquoise inlay panels and turned legs.', '', '{}', null, null, array[photo_base || 'inlaid-low-table-1.webp'], false, true),
  ('Brass-Inlay Low Table', 'brass-inlay-low-table', 'chests-consoles-side-tables', 'Low rectangular table with a carved top, a brass inlay pattern and short turned legs.', '', '{}', null, null, array[photo_base || 'brass-inlay-low-table-1.webp'], false, true),
  ('Carved Chess Table', 'carved-chess-table', 'chests-consoles-side-tables', 'Round carved wooden table with a chessboard top, pull-out trays and a pedestal base.', '', '{}', null, null, array[photo_base || 'carved-chess-table-1.webp'], false, true),
  ('Mosaic Side Cabinet', 'mosaic-side-cabinet', 'chests-consoles-side-tables', 'Low side cabinet with a drawer and a door panelled in circular mosaic motifs.', '', '{}', null, null, array[photo_base || 'mosaic-side-cabinet-1.webp'], false, true),
  ('Carved Side Table', 'carved-side-table', 'chests-consoles-side-tables', 'Wooden side table with a square top set with tile inlay and turned legs.', '', '{}', null, null, array[photo_base || 'carved-side-table-1.webp'], false, true),
  ('Antique Arched Wardrobe', 'antique-arched-wardrobe', 'chests-consoles-side-tables', 'Tall wooden wardrobe with arched carved double doors and decorative metal studs.', '', '{}', null, null, array[photo_base || 'antique-arched-wardrobe-1.webp'], false, true),
  ('Carved Dressing Table', 'carved-dressing-table', 'chests-consoles-side-tables', 'Dark wood dressing table with carved drawers, round knob handles and a matching bedside table.', '', '{}', null, null, array[photo_base || 'carved-dressing-table-1.webp'], false, true),
  ('Door Bookshelf', 'door-bookshelf', 'tv-consoles-shoe-racks-bookshelves', 'Tall bookshelf with a richly carved wooden frame and open shelves.', '', '{}', '6 ft x 36 in', null, array[photo_base || 'door-bookshelf-1.webp'], false, true),
  ('Riwaayat Bookshelf', 'riwaayat-bookshelf', 'tv-consoles-shoe-racks-bookshelves', 'Carved wooden bookshelf with open shelves and arched details, handcrafted from premium solid wood.', '', '{}', '6 ft x 42 in', null, array[photo_base || 'riwaayat-bookshelf-1.webp', photo_base || 'riwaayat-bookshelf-2.webp'], false, true),
  ('Carved Open-Shelf Cabinet', 'carved-open-shelf-cabinet', 'tv-consoles-shoe-racks-bookshelves', 'Tall carved wooden cabinet with open top shelves and two studded doors below.', '', '{}', null, null, array[photo_base || 'carved-open-shelf-cabinet-1.webp'], false, true),
  ('Carved Display Cabinet', 'carved-display-cabinet', 'tv-consoles-shoe-racks-bookshelves', 'Tall carved cabinet with glass doors and display shelves, in a dark wood finish.', '', '{}', null, null, array[photo_base || 'carved-display-cabinet-1.webp'], false, true),
  ('Arched Carved Cabinet', 'arched-carved-cabinet', 'tv-consoles-shoe-racks-bookshelves', 'Tall arched cabinet with carved panels, open shelves above and two doors below.', '', '{}', null, null, array[photo_base || 'arched-carved-cabinet-1.webp'], false, true),
  ('Turquoise Arched Bookshelf', 'turquoise-arched-bookshelf', 'tv-consoles-shoe-racks-bookshelves', 'Tall arched bookshelf in a carved wooden frame, finished in turquoise.', '', '{}', null, null, array[photo_base || 'turquoise-arched-bookshelf-1.webp'], false, true),
  ('Slim Glass-Panel Cabinet', 'slim-glass-panel-cabinet', 'tv-consoles-shoe-racks-bookshelves', 'Slim tall cabinet with a carved frame and a glass-panelled door.', '', '{}', null, null, array[photo_base || 'slim-glass-panel-cabinet-1.webp'], false, true),
  ('Carved Bookshelf with Drawers', 'carved-bookshelf-with-drawers', 'tv-consoles-shoe-racks-bookshelves', 'Tall wooden bookcase with open shelves, carved sides and two drawers at the base.', '', '{}', null, null, array[photo_base || 'carved-bookshelf-with-drawers-1.webp'], false, true),
  ('TV Console with Side Cabinets', 'tv-console-with-side-cabinets', 'tv-consoles-shoe-racks-bookshelves', 'Low wooden TV console with open and closed storage, flanked by matching bedside cabinets.', '', '{}', null, null, array[photo_base || 'tv-console-with-side-cabinets-1.webp'], false, true)
  on conflict (slug) do nothing;
end $$;

-- Check the result afterwards:
-- select category_slug, count(*) from public.products where published group by category_slug order by category_slug;
