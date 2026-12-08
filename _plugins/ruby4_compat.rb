# frozen_string_literal: true

# Ruby 3.2 removed Object#tainted?. Liquid 4.0.3, pinned by github-pages, still calls it.
# GitHub Pages runs an older Ruby, where these methods already exist, so this file does nothing there.
unless "".respond_to?(:tainted?)
  class Object
    def tainted? = false
    def taint = self
    def untaint = self
  end
end

# pathutil 0.16.2 passes a keyword hash to File.read as a positional argument.
# Ruby 3+ rejects that. Jekyll serve hits it while checking /proc/version.
module Ruby4PathutilRead
  def read(*args, **kwd)
    kwd[:encoding] ||= encoding
    if normalize[:read]
      File.read(self, *args, **kwd).encode(universal_newline: true)
    else
      File.read(self, *args, **kwd)
    end
  end

  def binread(*args, **kwd)
    kwd[:encoding] ||= encoding
    if normalize[:read]
      File.binread(self, *args, **kwd).encode(universal_newline: true)
    else
      File.binread(self, *args, **kwd)
    end
  end

  def readlines(*args, **kwd)
    kwd[:encoding] ||= encoding
    if normalize[:read]
      File.readlines(self, *args, **kwd).each { |line| line.encode!(universal_newline: true) }
    else
      File.readlines(self, *args, **kwd)
    end
  end

  def write(data, *args, **kwd)
    kwd[:encoding] ||= encoding
    if normalize[:write]
      File.write(self, data.encode(crlf_newline: true), *args, **kwd)
    else
      File.write(self, data, *args, **kwd)
    end
  end

  def binwrite(data, *args, **kwd)
    kwd[:encoding] ||= encoding
    if normalize[:write]
      File.binwrite(self, data.encode(crlf_newline: true), *args, **kwd)
    else
      File.binwrite(self, data, *args, **kwd)
    end
  end
end

# Ruby's bundled-gems wrapper replaces Kernel#require after this file loads,
# so a require hook does not survive. Watch for Pathutil's class body to finish.
TracePoint.new(:end) do |point|
  next unless defined?(Pathutil)
  next unless point.self == Pathutil
  next if Ruby4PathutilRead.const_defined?(:APPLIED)

  Pathutil.prepend(Ruby4PathutilRead)
  Ruby4PathutilRead.const_set(:APPLIED, true)
  point.disable
end.enable
