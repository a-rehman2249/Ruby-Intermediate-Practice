
class Playlist
  include Enumerable
  Song = Struct.new(:title, :seconds)

  def initialize
    @songs=[]
  end

  def add(title, seconds)
    @songs << Song.new(title,seconds)
    self       #allows chaining
  end

  def each
    if block_given?
      @songs.each { |song| yield song }
    else
      enum_for(:each)  #if we don't provide the curly braces then this helps out
    end
  end
end

songs = Playlist.new
songs.add("ali",120)
p songs.sum {|idx| idx[:seconds]}