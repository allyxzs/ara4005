require "spec"
require "../src/ara4005"

describe Ara4005 do
  it "identifies itself in three languages" do
    Ara4005.summary("en").should contain("ARA 4005")
    Ara4005.summary("pt").should contain("ARA 4005")
    Ara4005.summary("es").should contain("ARA 4005")
  end

  it "has celebration ideas in EN, PT and ES" do
    Ara4005::IDEAS.size.should eq(4)
    Ara4005::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4005.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4005::Task.new("a", true), Ara4005::Task.new("b")]
    Ara4005.tasks_done(tasks).should eq(1)
    guests = [Ara4005::Guest.new("Ana", 1, true), Ara4005::Guest.new("Bob", 2)]
    Ara4005.confirmed_count(guests).should eq(1)
    Ara4005.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4005.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4005::Moment.new("20:00", "toast"), Ara4005::Moment.new("19:00", "arrival")]
    Ara4005.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4005.search_ideas("", "en").size.should eq(4)
    Ara4005.privacy_note("en").should contain("device")
    Ara4005.privacy_note("pt").should contain("aparelho")
    Ara4005.privacy_note("es").should contain("dispositivo")
  end
end
