# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-01

fixture 'Page Splitting' do
  file '01-page-splitting.tex'
  build_timeout "1m"

  test 'The PDF has 6 pages' do
    expect(generated_pdf.pages.count).to eq(6)
  end

  test('No debug frames appear on any page.') do
    expect(generated_pdf.pages).to all(have_attributes(frames: have_attributes(count: 0)))
  end

  test 'Page 1 contains the short-content title and its content.' do
    expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])).to eq('ShortcontentSHORTCONTENTFITSONFRONT')
  end

  test 'Page 2 is a blank back page.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test "Page 3 has the front title 'Natural overflow'." do
    expect(generated_pdf.pages[2].text_lines[0].text).to include('Natural overflow')
  end

  test 'Pages 3 and 4 contain the complete Lorem Ipsum text in order.' do
    lines = generated_pdf.pages[2].text_lines.drop(1).map(&:text) + generated_pdf.pages[3].text_lines.map(&:text)
    actual_text = lines.each_with_index.each_with_object(+'') do |(line, index), text|
      if index.positive?
        if lines[index - 1].rstrip.end_with?('-')
          text.rstrip!
          text.chop!
        else
          text << ' '
        end
      end
      text << line
    end

    expected_text = <<~LOREM
      Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum vel ornare nibh, a lacinia lacus. Phasellus hendrerit posuere dui, elementum ultricies augue pellentesque a. Nullam fermentum sollicitudin ipsum non dignissim. Fusce rhoncus turpis id condimentum mollis. Nullam ac libero et lacus eleifend fringilla. Maecenas ut condimentum leo. Praesent hendrerit augue commodo odio auctor, et congue nunc porta. Sed id bibendum lectus. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Praesent aliquam diam id justo sollicitudin iaculis.

      Donec suscipit tempor pellentesque. Proin ipsum turpis, volutpat non eros sit amet, sollicitudin suscipit lectus. Praesent a lacus mollis justo dictum pellentesque. Etiam sodales lectus sit amet luctus dictum. Duis nec massa nibh. Quisque pharetra sem quis porttitor lobortis. Curabitur dictum, purus vel commodo imperdiet, sem magna iaculis est, id eleifend nisi risus pretium velit. Suspendisse id quam tempor, gravida diam at, placerat nibh. Suspendisse ante odio, malesuada vitae ultricies non, facilisis in elit. In hac habitasse platea dictumst. Pellentesque egestas orci eros. Suspendisse aliquet diam non sapien venenatis, non sollicitudin dui placerat. Integer molestie odio eu pellentesque sodales. Suspendisse eleifend tortor eget nibh sodales, nec iaculis massa posuere. Phasellus a purus nec diam aliquam placerat vel vitae mauris.

      Integer pharetra, odio at vestibulum pulvinar, lorem orci pharetra justo, a pretium neque lorem vitae neque. Proin aliquet velit lacinia, pharetra massa non, rhoncus dolor. Quisque lacinia volutpat tincidunt. Fusce in libero placerat, aliquam dui vel, tempor mi. Fusce tempus odio sed tincidunt lacinia. Pellentesque et tempor leo. Nullam scelerisque nibh non orci luctus scelerisque. Sed porttitor, ante quis eleifend elementum, dolor magna congue ligula, vitae posuere libero nisl sit amet enim. Mauris venenatis mauris quam, vitae aliquam leo ullamcorper fringilla. Nullam gravida non libero eleifend aliquet. Donec in urna at mauris ornare ornare id et turpis.

      Phasellus posuere turpis non ipsum egestas faucibus. Vivamus sit amet egestas erat, et pulvinar ipsum. Fusce aliquet pretium tempus. Praesent id nunc at odio interdum placerat dignissim quis tellus. Nunc posuere, nunc sed aliquet lacinia, tellus est maximus dolor, eget dignissim purus est a nulla. Nullam sodales eleifend sollicitudin. Aenean sollicitudin vel tellus eu luctus. Pellentesque auctor molestie nisi a scelerisque. Curabitur tellus lorem, euismod sed felis ut, ullamcorper pretium est.
    LOREM

    expect(actual_text.gsub(/\s+/, ' ').strip).to eq(expected_text.gsub(/\s+/, ' ').strip)
  end

  test 'Page 4 continues the Lorem Ipsum text on an untitled continuation page.' do
    lines = generated_pdf.pages[3].text_lines
    expect(lines).not_to be_empty
  end

  test 'Page 5 contains the title and only the content before the explicit page break.' do
    lines = generated_pdf.pages[4].text_lines.map(&:text)
    normalized_lines = lines.map { |line| line == 'Explicit page break' ? line : line.gsub(/\s+/, '') }
    expect(normalized_lines).to eq(['Explicit page break', 'CONTENTBEFORENEWPAGE'])
  end

  test 'Page 6 contains only the content after the explicit page break.' do
    lines = generated_pdf.pages[5].text_lines.map(&:text)
    normalized_lines = lines.map { |line| line.gsub(/\s+/, '') }
    expect(normalized_lines).to eq(['CONTENTAFTERNEWPAGE'])
  end
end
