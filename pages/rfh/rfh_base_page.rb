# frozen_string_literal: true

require_relative "../base_page"
require "capybara/dsl"
require "rspec/expectations"
require "features/support/shared_fabs_comps"
require "features/support/a11y_assertions"
require "features/support/shared_energy_comps"
require "features/support/shared_signin_comps"
require "features/support/shared_rfh_comps"

class RfhBasePage < BasePage
  include Capybara::DSL
  include RSpec::Matchers
  include SharedFabsComps
  include A11yAssertions
  include SharedEnergyComps
  include SharedDfeSignInComps
  include SharedRfhComps
end
