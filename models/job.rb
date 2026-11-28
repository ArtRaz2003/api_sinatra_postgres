class Job < Sequel::Model
  many_to_one :company
  one_to_many :applies

  def to_api
    {
      id: id,
      name: name,
      place: place,
      company_id: company_id
    }
  end
end