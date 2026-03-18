# frozen_string_literal: true

require_relative '../lib/linkedlists/linkedlist'

describe LinkedList::LinkedList do
  subject(:ll) { LinkedList::LinkedList.new }

  describe '#empty?' do
    let(:node) { LinkedList::Node.new(value: 10, child: nil) }
    it 'empty list.' do
      expect(ll).to be_empty
    end

    it 'one element list' do
      ll.first = node
      ll.last = node
      expect(ll).not_to be_empty
    end
  end

  describe '#add:' do
    it 'updates length by 1' do
      [1, 2, 3, 4, 5].each do |i|
        expect { ll.add(value: i) }.to change { ll.length }.by(1)
        expect(ll.length).to eql(i)
      end
    end

    it 'adds nodes to the tail' do
      [1, 2, 3, 4, 5].each do |i|
        ll.add(value: i)
        expect(ll.first.value).to eql(1)
        expect(ll.last.value).to eql(i)
      end
    end
  end

  describe '#unshift:' do
    it 'updates length by 1' do
      [1, 2, 3, 4, 5].each do |i|
        expect { ll.unshift(value: i) }.to change { ll.length }.by(1)
        expect(ll.length).to eql(i)
      end
    end

    it 'adds nodes to the head' do
      [1, 2, 3, 4, 5].each do |i|
        ll.unshift(value: i)
        expect(ll.first.value).to eql(i)
        expect(ll.last.value).to eql(1)
      end
    end
  end

  describe '#shift' do
    it 'removes nodes from the head until empty' do
      [1, 2, 3, 4, 5].each do |i|
        ll.unshift(value: i)
      end

      [5, 4, 3, 2, 1].each do |i|
        result = ll.shift
        expect(result).to eql(i)
        expect(ll.length).to eql(i - 1)
      end
      expect(ll).to be_empty
    end
  end

  describe '#to_a' do
    it 'returns an empty array if list is empty' do
      result = ll.to_a
      expect(result).to be_a(Array)
      expect(result.length).to eql(0)
    end

    it 'returns an array of values' do
      [1, 2, 3, 4, 5].each do |i|
        ll.unshift(value: i)
      end
      [5, 4, 3, 2, 1].each do |i|
        result = ll.to_a
        expect(result).to be_a(Array)
        expect(result.length).to eql(i)
        expect(result[0]).to eql(i)
        ll.shift
      end
      expect(ll).to be_empty
    end
  end

  describe '#to_s' do
    it 'returns a string representation of an array.' do
      [1, 2, 3].each do |i|
        ll.unshift(value: i)
      end
      expect(ll.to_s).to eql(ll.to_a.to_s)
    end
    it 'returns a string representation of an array.' do
      %w[A B C].each do |i|
        ll.unshift(value: i)
      end
      expect(ll.to_s).to eql(ll.to_a.to_s)
    end
  end

  describe '#delete' do
    it 'delete repeating head' do
      arr = [2, 1, 1, 1]
      arr.each do |i|
        ll.unshift(value: i)
      end
      ll.delete(value: 1)
      expect(ll.to_a).to eql([2])
      expect(ll.length).to eql(1)
      ll.delete(value: 2)
      expect(ll.to_a).to eql([])
      expect(ll.length).to eql(0)
    end
    it 'delete repeating tail' do
      arr = [1, 1, 1, 2]
      arr.each do |i|
        ll.unshift(value: i)
      end
      ll.delete(value: 1)
      expect(ll.to_a).to eql([2])
      expect(ll.length).to eql(1)
      ll.delete(value: 2)
      expect(ll.to_a).to eql([])
      expect(ll.length).to eql(0)
    end
    it 'delete repeating values' do
      arr = [1, 1, 1, 1]
      arr.each do |i|
        ll.unshift(value: i)
      end
      ll.delete(value: 1)
      expect(ll.to_a).to eql([])
      expect(ll.length).to eql(0)
    end
  end

  describe '#insert' do
    it 'insert on empty list' do
      ll.insert(value: 4, after: 0)
      expect(ll.length).to eql(1)
      expect(ll.to_a).to eql([4])
    end
    it 'insert head of list' do
      ll.unshift(value: 2)
      ll.insert(value: 1, after: 0)
      expect(ll.length).to eql(2)
      expect(ll.to_a).to eql([1, 2])
    end

    it 'insert end of list' do
      ll.unshift(value: 5)
      ll.insert(value: 6, after: 5)
      expect(ll.length).to eql(2)
      expect(ll.to_a).to eql([5, 6])
    end
    it 'insert mid list' do
      arr = [6, 5, 4, 2, 1]
      arr.each do |i|
        ll.unshift(value: i)
      end
      ll.insert(value: 3, after: 2)
      expect(ll.length).to eql(6)
      expect(ll.to_a).to eql((1..6).to_a)
    end
  end
  describe '#+(other)' do
    let(:list1) { LinkedList::LinkedList.new }
    let(:list2) { LinkedList::LinkedList.new }
    it 'add two single item lists' do
      list1.unshift(value: 0)
      list2.unshift(value: 1)
      result = list1 + list2
      expect(result.to_a).to eql([0, 1])
    end
    it 'add two multi item lists' do
      arr1 = [0, 1, 2, 3]
      arr2 = [4, 5, 6, 7]
      arr1.each do |i|
        list1.add(value: i)
      end
      arr2.each do |i|
        list2.add(value: i)
      end
      result = list1 + list2
      expect(result.to_a).to eql((0..7).to_a)
      expect(result.length).to eql(8)
    end
  end
end
