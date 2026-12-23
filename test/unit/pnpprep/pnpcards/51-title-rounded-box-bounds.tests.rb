# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-52

fixture 'Title Rounded Box Bounds' do
  file '51-title-rounded-box-bounds.tex'
  build_timeout "1m"

  test 'Scaled box dimensions never exceed their available areas.' do
    expect(generated_pdf.pages.count).to eq(238)
    expect(log).not_to include('Package title-test Error')
  end
end
