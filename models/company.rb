class Company < Sequel::Model
  one_to_many :jobs

  dataset_module do
    def by_name(name)
      where(Sequel.ilike(:name, "%#{name}%"))
    end

    def by_location(location)
      where(Sequel.ilike(:location, "%#{location}%"))
    end
  end

  def self.company_jobs(name)
    return [].to_json if name.nil? || name.empty?

    company = by_name(name).first
    return [].to_json if company.nil?

    jobs = Job.company_jobs(company.id).all
    jobs.empty? ? [].to_json : MultiJson.dump(jobs.map(&:to_api))
  end

  def to_api
    {
      id: id,
      name: name,
      location: location
    }
  end
end