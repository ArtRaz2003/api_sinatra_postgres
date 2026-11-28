class Apply < Sequel::Model
  many_to_one :job
  many_to_one :geek

  def to_api
    {
      id: id,
      job_id: job_id,
      geek_id: geek_id,
      read: read,
      invited: invited
    }
  end
end