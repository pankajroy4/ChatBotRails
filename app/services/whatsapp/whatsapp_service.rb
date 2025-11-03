# # ==================== app/services/whatsapp_service.rb ====================
# class Whatsapp::WhatsappService
#   GRAPH_BASE = "https://graph.facebook.com/v23.0"
#   # This is user's subscribed product
#   PRODUCTS = [
#     { "id" => "fdhs437hsd", "name" => "Red Shoes", "price" => 1499 , "unit" => "piece" },
#     { "id" => "pmf9423hr", "name" => "Blue Jeans", "price" => 2299 , "unit" => "piece" },
#     { "id" => "vnd392hfa", "name" => "Leather Belt", "price" => 799 , "unit" => "piece" },
#   ]

#   #This is all products, we show this when user is going for order booking.
#   ALL_PRODUCTS = [
#     { "id" => "fdhs437hsd", "name" => "Red Shoes", "price" => 1499 , "unit" => "piece" },
#     { "id" => "pmf9423hr", "name" => "Blue Jeans", "price" => 2299 , "unit" => "piece" },
#     { "id" => "vnd392hfa", "name" => "Leather Belt", "price" => 799 , "unit" => "piece" },
    
#     { "id" => "fdhscxf78r", "name" => "Milk", "price" => 50 , "unit" => "Liter" },
#     { "id" => "pmf85h4gdf", "name" => "Paneer", "price" => 225 , "unit" => "KG" },
#     { "id" => "vxn8nxgtt", "name" => "Oil", "price" => 160 , "unit" => "Liter" },
#   ]

#   # This is users ordered products. We get this products from user's order
#   CHANGE_ORDER_PRODUCTS = [
#     { "id" => "fdhscxf78r", "name" => "Milk", "price" => 50 , "unit" => "Liter", "qty" => 5 },
#     { "id" => "pmf85h4gdf", "name" => "Paneer", "price" => 225 , "unit" => "KG", "qty" => 3 },
#     { "id" => "vxn8nxgtt", "name" => "Oil", "price" => 160 , "unit" => "Liter", "qty" => 6 },
#   ]

#   def self.send_request(tenant, payload)
#     url = "#{GRAPH_BASE}/#{tenant.phone_number_id}/messages"
#     headers = {
#       "Authorization" => "Bearer #{tenant.access_token}",
#       "Content-Type" => "application/json",
#     }
#     resp = HTTParty.post(url, body: payload.to_json, headers: headers)
#     if resp.success?
#       WHATSAPP_LOGGER.info("[WhatsApp #{tenant.name} - #{tenant.id}] Success: #{resp.body}")
#     else
#       WHATSAPP_LOGGER.error("[WhatsApp #{tenant.name} - #{tenant.id}] Error: #{resp.code} - #{resp.body}")
#     end
#     resp
#   end

#   def self.send_text(tenant, to, text)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: text },
#     }
#     send_request(tenant, payload)
#   end

#   def self.send_list(tenant, to, header:, body:, button_text:, sections:)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "list",
#         header: { type: "text", text: header },
#         body: { text: body },
#         action: { button: button_text, sections: sections },
#       },
#     }
#     send_request(tenant, payload)
#   end

#   def self.send_buttons(tenant, to, body:, buttons:)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         body: { text: body },
#         action: {
#           buttons: buttons.map { |b| { type: "reply", reply: { id: b[:id], title: b[:title] } } },
#         },
#       },
#     }
#     send_request(tenant, payload)
#   end

#   def self.send_catlog(tenant, to)
#     payload = {
#       messaging_product: "whatsapp",
#       recipient_type: "individual",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "catalog_message",
#         body: {
#           text: "Hello, Welcome to SimpleDairy catlog! Thanks for your interest. Select an item to view details.",
#         },
#         action: {
#           name: "catalog_message",
#           name: "catalog_message",
#         # parameters: {
#         #   "thumbnail_product_retailer_id": "va3imabww0",
#         # },
#         },
#         footer: {
#           text: "SimpleDairy Catalog",
#         },
#       },
#     }
#     send_request(tenant, payload)
#   end

#   def self.send_interactive_greeting_menu(tenant, to)
#     payload = {
#       messaging_product: "whatsapp",
#       recipient_type: "individual",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         header: {
#           type: "image",
#           image: { link: "https://play-lh.googleusercontent.com/NJ1Yz93X4DKMEssUnNt2upiTiSgSi6goIpU4ko7J2IIcUwVZc5p_XzgzXgzUNuqOUnyg" },
#         },
#         body: { text: "Welcome to SimpleDairy! Please choose an option:" },
#         footer: { text: "SimpleDairy - Daily Dairy needs Solution" },
#         action: {
#           buttons: [
#             {
#               type: "reply",
#               reply: { id: "CANCEL_ORDER", title: "Cancel Order" },
#             },
#             {
#               type: "reply",
#               reply: { id: "CHANGE_ORDER", title: "Change Order" },
#             },
#             {
#               type: "reply",
#               reply: { id: "MORE_ACTION", title: "More Action" },
#             },
#           ],
#         },
#       },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_interactive_more_menu(tenant, to)
#     payload = {
#       messaging_product: "whatsapp",
#       recipient_type: "individual",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         header: {
#           type: "image",
#           image: { link: "https://play-lh.googleusercontent.com/NJ1Yz93X4DKMEssUnNt2upiTiSgSi6goIpU4ko7J2IIcUwVZc5p_XzgzXgzUNuqOUnyg" },
#         },
#         body: { text: "Welcome to SimpleDairy! Please choose an option:" },
#         footer: { text: "SimpleDairy - Daily Dairy needs Solution" },
#         action: {
#           buttons: [
#             {
#               type: "reply",
#               reply: { id: "VIEW_CATALOG", title: "View Products" },
#             },
#             {
#               type: "reply",
#               reply: { id: "REQUEST_LEAVE", title: "Request Leave" },
#             },
#             {
#               type: "reply",
#               reply: { id: "ORDER_BOOKING", title: "Place Order" },
#             },
#           ],
#         },
#       },
#     }

#     send_request(tenant, payload)
#   end

#   # Common method
#   def self.send_shift_selection(tenant, to, text = nil)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         body: {
#           text: text,
#         },
#         action: {
#           buttons: [
#             { type: "reply", reply: { id: "SHIFT_MORNING", title: "Morning" } },
#             { type: "reply", reply: { id: "SHIFT_EVENING", title: "Evening" } },
#             { type: "reply", reply: { id: "SHIFT_BOTH", title: "Both" } },
#           ],
#         },
#       },
#     }
#     send_request(tenant, payload)
#   end

#   # ====================== Order Booking ==========================

#   def self.send_order_booking_products(tenant, to)
#     indexed_products = []
#     product_lines = ALL_PRODUCTS.each_with_index.map do |item, index|
#       indexed_products <<  { "index" => index + 1, "product_id" => item["id"] }
#       "#{index + 1}️⃣ #{item["name"]} - ₹#{item["price"]}/#{item["unit"]}"
#     end.join("\n")

#     # Store in session for lookup later
#     session = Session.find_by(tenant: tenant, phone: to)
#     session.data["order_booking_product_mapping"] = indexed_products
#     session.save!

#     message_text = <<~MSG
#       Please select the products you want to order:
#       #{product_lines}

#       Please reply with the number(s) of the items you want to order.
#       Example: *1,3*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: message_text.strip },
#     }

#     send_request(tenant, payload)

#   end

#   def self.send_order_booking_product_quantity_selection(tenant, to, selected_product_indices)
#     session = Session.find_by(tenant: tenant, phone: to)
#     return unless session && session.data.present?

#     data = session.data || {}
#     product_mapping = data["order_booking_product_mapping"] || []

#     # Step 1: Map indices to product_ids
#     selected_product_ids = product_mapping
#       .select { |item| selected_product_indices.include?(item["index"]) }
#       .map { |item| item["product_id"] }

#     # Step 2: Fetch full product details
#     selected_products = ALL_PRODUCTS.select { |p| selected_product_ids.include?(p["id"]) }
#     #Now, Here we need to store the selected product
#     data["selected_product_for_order_booking"] = selected_products
#     session.save

#     # Step 3: Format product list (aligned)
#     product_lines = selected_products.each_with_index.map do |item, index|
#       "#{index + 1}️⃣  • #{item["name"]} – ₹#{item["price"]}/#{item["unit"]}"
#     end.join("\n")

#     message_text = <<~MSG
#       You have selected the following product(s):
#       #{product_lines}

#       Please enter the quantities for each, separated by commas in selected products order.
#       Example: 1.5, 0.5
#       *Quantity will be treated as per the given Unit*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: message_text.strip },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_interactive_order_booking_confirmation(tenant, to)
#     session = Session.find_by(tenant: tenant, phone: to)
#     return unless session && session.data.present?

#     data = session.data || {}
#     selected_products = data["selected_product_for_order_booking"] || []

#     shift = data["order_booking_shift"] || "Not specified"
#     dates = data["order_booking_dates"] || []

#     total_value = 0.0
#     product_lines = selected_products.each_with_index.map do |item, index|
#       product_value = (item["qty"] * item["price"]).round(2)
#       total_value += product_value
#       "#{index + 1}️⃣  • #{item["name"]} - #{item["qty"]} #{item["unit"]} × ₹#{item["price"]} = ₹#{product_value}"
#     end.join("\n")

#     formatted_dates = Array(dates).map do |d|
#       if d.include?("to")
#         start_date, end_date = d.split(" to ").map { |x| Date.parse(x).strftime("%b %d, %Y") rescue x }
#         "#{start_date} to #{end_date}"
#       else
#         Date.parse(d).strftime("%b %d, %Y") rescue d
#       end
#     end.join(", ")

#     message_text = <<~MSG
#       *Your Order Summary:* 
#       #{product_lines}

#       Total: *₹#{total_value}*
#       Scheduled order date: *#{formatted_dates}*
#       Order delivery shift: *#{shift.capitalize}*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         body: { text: message_text.strip },
#         action: {
#           buttons: [
#             {
#               type: "reply",
#               reply: { id: "CONFIRM_ORDER_BOOKING", title: "Confirm" },
#             },
#             {
#               type: "reply",
#               reply: { id: "CANCEL_ORDER_BOOKING", title: "Cancel" },
#             },
#           ],
#         },
#       },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_order_booking_confirmed(tenant, to)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: {
#         body: "*Thank you!*♥️\n*Your order has been confirmed!*🎉\nReply menu to explore more!",
#       },
#     }
#     send_request(tenant, payload)
#   end

#   def self.send_order_booking_cancelled(tenant, to)
#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: {
#         body: "Your order has been cancelled as per your request. If this was a mistake, reply *menu* to place a new order.",
#       },
#     }

#     send_request(tenant, payload)
#   end

#   # ======================= Order Change ==============================

#   def self.send_order_change_product_selection(session, tenant, to)
#     indexed_products = []

#     product_lines = CHANGE_ORDER_PRODUCTS.each_with_index.map do |item, index|
#       indexed_products << { "index" => index + 1, "product_id" => item["id"], "qty" => item["qty"] }
#       "#{index + 1}️⃣ #{item["name"]} - ₹#{item["price"]}/#{item["unit"]}, Qty - #{item["qty"]} #{item["unit"]}"
#     end.join("\n")

#     session.data["order_change_product_mapping"] = indexed_products
#     session.save!

#     message_text = <<~MSG
#       Sure! Here is your order: 
#       #{product_lines}

#       Please reply with the number(s) of the items you want to change:
#       Example: *1,3*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: message_text.strip },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_order_change_quantity_selection(session, tenant, to, selected_product_indices)
    
#     data = session.data || {}
#     product_mapping = data["order_change_product_mapping"] || []

#     # Step 1: Map indices to product_ids
#     selected_product_ids = product_mapping
#       .select { |item| selected_product_indices.include?(item["index"]) }
#       .map { |item| item["product_id"] }

#     # Step 2: Fetch full product details
#     selected_products = CHANGE_ORDER_PRODUCTS.select { |p| selected_product_ids.include?(p["id"]) }
#     #Now, Here we need to store the selected product
#     data["selected_product_for_order_change"] = selected_products
#     session.save

#     # Step 3: Format product list (aligned)
#     product_lines = selected_products.each_with_index.map do |item, index|
#       "#{index + 1}️⃣  • #{item["name"]} – ₹#{item["price"]}/#{item["unit"]}, Qty - #{item["qty"]} #{item["unit"]}"
#     end.join("\n")

#     message_text = <<~MSG
#       You have selected the following product(s):
#       #{product_lines}

#       Please enter the new quantity for each, separated by commas in selected products order.
#       Example: 1.5, 0.5
#       *Quantity will be treated as per the given Unit*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: message_text.strip },
#     }

#     send_request(tenant, payload)
#   end
  
#   def self.send_interactive_order_change_confirmation(session,tenant, to)
#     data = session.data || {}
#     selected_products = data["selected_product_for_order_change"] || []

#     shift = data["order_change_shift"] || "Not specified"
#     dates = data["order_change_dates"] || []

#     product_lines = selected_products.each_with_index.map do |item, index|
#       "#{index + 1}️⃣ #{item["name"]} – ₹#{item["price"]}/#{item["unit"]}, Qty – _~#{item["qty"]} #{item["unit"]}~_ → *#{item["new_qty"]} #{item["unit"]}*"
#     end.join("\n")


#     formatted_dates = Array(dates).map do |d|
#       if d.include?("to")
#         start_date, end_date = d.split(" to ").map { |x| Date.parse(x).strftime("%b %d, %Y") rescue x }
#         "#{start_date} to #{end_date}"
#       else
#         Date.parse(d).strftime("%b %d, %Y") rescue d
#       end
#     end.join(", ")

#     message_text = <<~MSG
#       *Order Update Summary:* 
#       #{product_lines}

#       Oder will be updated for: *#{formatted_dates}*
#       Order delivery shift: *#{shift.capitalize}*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         body: { text: message_text.strip },
#         action: {
#           buttons: [
#             {
#               type: "reply",
#               reply: { id: "CONFIRM_ORDER_CHANGE", title: "Confirm" },
#             },
#             {
#               type: "reply",
#               reply: { id: "CANCEL_ORDER_CHANGE", title: "Cancel" },
#             },
#           ],
#         },
#       },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_order_change_confirmed(tenant, to)
#     message = "*Your order has been updated!*\nReply menu to explore more!"
#     send_text(tenant, to, message)
#   end

#   def self.send_order_change_cancelled(tenant, to)
#     message = "*Your order update has been cancelled!*\nReply menu to explore more!"
#     send_text(tenant, to, message)
#   end

#   # ======================= Cancel Order =================================

#   def self.send_cancel_order_product_selection(tenant, to)
#     indexed_products = []
#     product_lines = PRODUCTS.each_with_index.map do |item, index|
#       indexed_products << { "index" => index + 1, "product_id" => item["id"] }
#       "#{index + 1}️⃣ #{item["name"]} - ₹#{item["price"]}/#{item["unit"]}"
#     end.join("\n")

#     # Store in session for lookup later
#     session = Session.find_by(tenant: tenant, phone: to)
#     session.data["cancel_order_product_mapping"] = indexed_products
#     session.save!

#     message_text = <<~MSG
#       Sure! Here is your recent order: 
#       #{product_lines}

#       Please reply with the number(s) of the items you want to cancel.
#       Example: *1,3*
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "text",
#       text: { body: message_text.strip },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_interactive_cancel_order_confirmation(tenant, to, selected_product_indices)
#     session = Session.find_by(tenant: tenant, phone: to)
#     return unless session && session.data.present?

#     data = session.data || {}
#     product_mapping = data["cancel_order_product_mapping"] || []

#     # Step 1: Map indices to product_ids
#     selected_product_ids = product_mapping
#       .select { |item| selected_product_indices.include?(item["index"]) }
#       .map { |item| item["product_id"] }

#     # Step 2: Fetch full product details
#     selected_products = PRODUCTS.select { |p| selected_product_ids.include?(p["id"]) }

#     shift = data["shift"] || "Not specified"
#     dates = data["dates"] || []

#     # Step 3: Format product list (aligned)
#     product_lines = selected_products.each_with_index.map do |item, index|
#       "#{index + 1}️⃣  • #{item["name"]} – ₹#{item["price"]}"
#     end.join("\n")

#     # Step 4: Format dates nicely
#     formatted_dates = Array(dates).map do |d|
#       if d.include?("to")
#         # Handle range like "2025-12-22 to 2025-12-28"
#         start_date, end_date = d.split(" to ").map { |x| Date.parse(x).strftime("%b %d, %Y") rescue x }
#         "#{start_date} to #{end_date}"
#       else
#         # Single date like "2025-12-12"
#         Date.parse(d).strftime("%b %d, %Y") rescue d
#       end
#     end.join(", ")

#     message_text = <<~MSG
#       You have selected the following product(s) to cancel:
#       #{product_lines}

#       Dates for which order will be cancelled:
#       #{formatted_dates}

#       Current delivery shift: *#{shift.capitalize}*

#       Do you want to confirm the cancellation?
#     MSG

#     payload = {
#       messaging_product: "whatsapp",
#       to: to,
#       type: "interactive",
#       interactive: {
#         type: "button",
#         body: { text: message_text.strip },
#         action: {
#           buttons: [
#             {
#               type: "reply",
#               reply: { id: "CONFIRM_CANCEL_ORDER", title: "Confirm" },
#             },
#             {
#               type: "reply",
#               reply: { id: "QUIT_CANCEL_ORDER", title: "Quit" },
#             },
#           ],
#         },
#       },
#     }

#     send_request(tenant, payload)
#   end

#   def self.send_cancel_order_confirmed(tenant, to)
#     message = <<~MSG
#       *Your cancel order request has been accepted!*
#       We have recorded your cancellation successfully.  

#       Thank you for using our service.
#     MSG

#     send_text(tenant, to, message)
#   end

#   def self.send_cancel_order_quit(tenant, to)
#     message = <<~MSG
#       *You have quited the cancel order process.*
#       No changes have been made to your orders.
#     MSG

#     send_text(tenant, to, message)
#   end
# end
