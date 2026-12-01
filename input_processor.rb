module InputProcessor
  INPUT_DIR = File.join(__dir__, "inputs")
  private_constant :INPUT_DIR

  class << self
    def read_lines(file)
      read_raw(file).lines(chomp: true)
    end

    private

    def read_raw(file)
      File.read(File.join(INPUT_DIR, file))
    end
  end
end