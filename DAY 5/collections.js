db = db.getSiblingDB("TMS_DB");

// Create 3 standard collections
db.createCollection("course_content");
db.createCollection("learner_feedback");
db.createCollection("activity_log");

// Task 4: Create validated_feedback with JSON Schema validation
db.createCollection("validated_feedback", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["learner_id", "rating", "feedback"],
      properties: {
        learner_id: {
          bsonType: "int",
          description: "learner_id must be an integer and is required"
        },
        rating: {
          bsonType: "int",
          minimum: 1,
          maximum: 5,
          description: "rating must be an integer between 1 and 5 and is required"
        },
        feedback: {
          bsonType: "string",
          description: "feedback must be a string and is required"
        }
      }
    }
  }
});

// Verify collections created
printjson(db.getCollectionNames());