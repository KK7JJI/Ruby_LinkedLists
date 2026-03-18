# frozen_string_literal: true

# namespace
module LinkedList
  # implement a linked list in ruby
  class LinkedList
    attr_accessor :length
    attr_writer :last

    def initialize
      @first = nil
      @last = nil
      @length = 0
    end

    def to_a
      list_nodes(@first).reverse
    end

    def to_s
      to_a.to_s
    end

    def first
      return nil if @first.nil?

      @first
    end

    def first=(node)
      @first = node if @first.nil?
    end

    def last
      return nil if empty?
      return @first if @last.nil?

      @last
    end

    def insert(value: nil, after: nil)
      # insert on end if after doesn't exist
      # new list if empty?
      return nil if value.nil?
      return unshift(value: value) if empty?
      return unshift(value: value) if after < @first.value

      cur_node = @first
      until cur_node.nil?
        if cur_node.value == after
          node = Node.new(value: value, child: nil)
          node.child = cur_node.child
          cur_node.child = node
          self.length += 1 unless value.nil?
          return cur_node
        end
        cur_node = cur_node.child
      end

      add(value: value)
      self
    end

    def add(value: nil)
      node = Node.new(value: value, child: nil)
      add_next_node(node) unless empty?
      add_first_node(node) if empty?

      self.length += 1
      self
    end

    def delete(value: nil)
      return self if empty? || value.nil?

      delete_head_case(value: value) while @first && @first.value == value

      prior_node = @first
      cur_node = @first.child unless @first.nil?
      cur_node = nil if @first.nil?

      until cur_node.nil?
        if cur_node.value == value
          prior_node.child = cur_node.child
          self.length -= 1
        else
          prior_node = cur_node
        end
        cur_node = cur_node.child
      end
      self
    end

    def shift(value: nil)
      return nil if empty?

      result = @first.value
      @first = @first.child
      self.length -= 1
      result
    end

    def unshift(value: nil)
      node = Node.new(value: value, child: nil)
      unshift_next_node(node) unless empty?
      unshift_first_node(node) if empty?

      self.length += 1
      self
    end

    def +(other)
      return nil unless valid_operands?(other: other)

      result = result_linkedlist

      result.last.child = other.first unless result.last.nil?
      result.last = other.first if result.last.nil?
      result.last = other.last
      result.length += other.length
      result
    end

    def empty?
      return true if @first.nil?

      false
    end

    private

    def result_linkedlist
      result = LinkedList.new
      result.first = @first
      result.last = @last
      result.length = length
      result
    end

    def valid_operands?(other: nil)
      msg = "#{other.class} cannot be coerced into LinkedList"
      raise TypeError, msg unless other.is_a?(LinkedList)
      raise 'Cannot add an empty list.' if other.empty?

      true
    end

    def list_nodes(node)
      return [] if node.nil?
      return [node.value] if node.child.nil?

      arr = list_nodes(node.child)
      arr << node.value
      arr
    end

    def delete_head_case(value: nil)
      while @first && @first.value == value
        @first = @first.child
        self.length -= 1
      end
    end

    def add_first_node(node)
      @first = node
      @first.child = nil
      @last = nil
    end

    def add_next_node(node)
      if @last.nil?
        @last = node
        @first.child = @last
      else
        @last.child = node
        @last = node
      end
    end

    def unshift_first_node(node)
      @first = node
      @first.child = nil
      @last = nil
    end

    def unshift_next_node(node)
      if @last.nil?
        @last = @first
        @first = node
        @first.child = @last
      else
        node.child = @first
        @first = node
      end
    end
  end

  # nodes used by linkedlist to track values and next nodes in the list.
  class Node
    attr_accessor :value, :child

    def initialize(value: nil, child: nil)
      @value = value
      @child = child
    end
  end
end
