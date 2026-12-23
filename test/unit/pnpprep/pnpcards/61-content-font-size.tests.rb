# encoding: utf-8
# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-62

{
  'A6 Cards' => '61-content-font-size-a6cards.tex',
  'A5 Cards' => '61-content-font-size-a5cards.tex',
  'A5 Imposed' => '61-content-font-size-a5imposed.tex',
  'A4 Imposed' => '61-content-font-size-a4imposed.tex'
}.each do |layout, file_name|
  fixture "Content Font Size — #{layout}" do
    file file_name
    build_timeout "1m"

    test 'The preamble setting is applied to card content.' do
      expect(log).to include('CARD-CONTENT-FONT-SIZE:13')
    end
  end
end
