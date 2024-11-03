atom_feed do |feed|
 feed.title "Who bought #{@product.title}"

 feed.update @latest_order.try(:updated_at)