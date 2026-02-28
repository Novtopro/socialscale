module Contents
  class Create
    prepend SimpleCommand

    attr_reader :creator, :params

    def initialize(creator:, params:)
      @creator = creator
      @params = params
    end

    def call
      content = creator.contents.build(params)

      unless content.save
        content.errors.each do |error|
          errors.add(error.attribute, error.message)
        end
      end

      content
    end
  end
end
