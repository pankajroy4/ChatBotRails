# frozen_string_literal: true

module Whatsapp
  module InputValidator
    extend self

    def validate_date_input(text)
      parts = text.downcase.split("to").map(&:strip)

      # Single date
      if parts.size == 1
        begin
          date = Date.strptime(parts.first, "%d-%m-%Y")
        rescue ArgumentError
          return [ false, t("validation.date.invalid_format") ]
        end

        if date < Date.today && date != Date.today
          return [ false, t("validation.date.past_date") ]
        end

        return [ true, date.strftime("%d-%m-%Y") ]
      end

      # Date range
      if parts.size == 2
        begin
          from = Date.strptime(parts[0], "%d-%m-%Y")
          to = Date.strptime(parts[1], "%d-%m-%Y")
        rescue ArgumentError
          return [ false, t("validation.date.invalid_range_format") ]
        end

        if from < Date.today
          return [ false, t("validation.date.past_start_date") ]
        elsif to < from
          return [ false, t("validation.date.end_before_start") ]
        end

        return [ true, "#{from.strftime("%d-%m-%Y")} to #{to.strftime("%d-%m-%Y")}" ]
      end

      [ false, t("validation.date.invalid_range_format") ]
    end

    def valid_quantity_list?(quantities, count)
       return [ false, t("validation.quantity.count_mismatch", count: count) ] unless quantities.size == count

      unless quantities.all?(&:positive?)
         return [ false, t("validation.quantity.must_be_positive") ]
      end

      [ true, quantities ]
    end

    def validate_shift_input(text)
      shift = text.strip.downcase

      valid_shifts = %w[morning evening both]
      return [ true, shift ] if valid_shifts.include?(shift)

     [ false, t("validation.shift.invalid") ]
    end

    def validate_selected_product_numbers(input_ids, session, key)
      mapping = session.data[key] || []
      valid_indexes = mapping.map { |item| item["index"] }

      invalid = input_ids - valid_indexes
      return [ false, t("validation.selection.invalid", invalid_items: invalid.join(", ")) ] unless invalid.empty?

      selected_product_ids = mapping.select { |m| input_ids.include?(m["index"]) }.map { |m| m["product_id"] }

      [ true, selected_product_ids ]
    end

    private

    def t(key, **opts)
      Whatsapp::I18nService.t(key, **opts)
    end
  end
end
