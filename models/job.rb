class Job < Sequel::Model
  many_to_one :company
  one_to_many :applies

  dataset_module do
    def by_name(name)
      where(Sequel.ilike(:name, "%#{name}%"))
    end

    def by_place(place)
      where(Sequel.ilike(:place, "%#{place}%"))
    end
  end

  def self.company_jobs(company_id)
    where(company_id: company_id)
  end

  def to_api
    {
      id: id,
      name: name,
      place: place,
      company_id: company_id
    }
  end
end