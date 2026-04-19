Pet.destroy_all

pets = [
  {
    name: "Tabby",
    breed: "Tabby Cat",
    age: 3,
    description: "A sweet and curious tabby cat looking for a forever home. Loves sunbeams and chin scratches."
  },
  {
    name: "Max",
    breed: "Golden Retriever",
    age: 5,
    description: "Loyal and energetic, Max loves fetch and long walks. Great with kids and other dogs."
  },
  {
    name: "Luna",
    breed: "Siamese Cat",
    age: 2,
    description: "Elegant and vocal, Luna will let you know exactly when it's dinner time. Very affectionate once she warms up."
  },
  {
    name: "Buddy",
    breed: "Beagle",
    age: 4,
    description: "A nose that never quits. Buddy loves sniffing out adventure and curling up on the couch afterward."
  },
  {
    name: "Cleo",
    breed: "Maine Coon",
    age: 6,
    description: "A gentle giant with a fluffy tail. Cleo gets along with everyone and enjoys being brushed."
  },
  {
    name: "Daisy",
    breed: "Labrador Retriever",
    age: 1,
    description: "A playful puppy still learning the ropes. Daisy is eager to please and loves belly rubs."
  },
  {
    name: "Oscar",
    breed: "Dachshund",
    age: 7,
    description: "Small but fearless. Oscar thinks he's a big dog and will guard the house from squirrels."
  },
  {
    name: "Mochi",
    breed: "Rabbit",
    age: 2,
    description: "Soft, quiet, and loves to binky around the living room. Does well in pairs."
  },
  {
    name: "Pepper",
    breed: "Border Collie",
    age: 3,
    description: "Incredibly smart and needs a job to do. Pepper thrives with an active family and plenty of space."
  }
]

photo_dir = Rails.root.join("docs/sample_photos")

pets.each do |attrs|
  pet = Pet.create!(attrs)

  Dir.glob(photo_dir.join("#{attrs[:name].downcase}_*.jpg")).sort.each do |path|
    pet.photos.attach(
      io: File.open(path),
      filename: File.basename(path),
      content_type: "image/jpeg"
    )
  end
end

puts "Seeded #{Pet.count} pets with photos"
