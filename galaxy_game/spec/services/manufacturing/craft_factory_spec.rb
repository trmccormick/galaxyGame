require 'rails_helper'

RSpec.describe Manufacturing::CraftFactory do
  def build(variant_data)
    described_class.build_from_blueprint(
      blueprint_id: 'generic_satellite',
      variant_data: variant_data,
      owner: nil,
      location: nil
    )
  end

  it 'stops with a reason when no craft id is given' do
    expect { build({}) }.to raise_error(/No craft id given/)
  end

  it 'stops with a reason when the craft id is not found' do
    expect { build({ 'id' => 'zzz_missing_zzz' }) }.to raise_error(/No craft found with id/)
  end
end
