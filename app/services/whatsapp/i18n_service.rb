# app/services/whatsapp/i18n_service.rb
module Whatsapp
  class I18nService
    def self.with_locale(locale)
      previous = I18n.locale
      I18n.locale = locale.to_sym
      yield
    ensure
      I18n.locale = previous
    end

    def self.t(key, **opts)
      I18n.t("whatsapp.#{key}", **opts)
    end
  end
end
