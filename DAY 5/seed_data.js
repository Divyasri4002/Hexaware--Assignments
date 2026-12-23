// Run this file in mongosh; database selection is shell-specific.
db = db.getSiblingDB("TMS_DB");

// ==========================================
// Insert 3+ Documents into Each Collection
// ==========================================

db.course_content.insertMany([
  { course_id: 1, title: "Python Basics", modules: ["Variables", "Loops", "Functions"], duration_hrs: 40 },
  { course_id: 2, title: "Java Foundations", modules: ["OOP", "Collections", "Streams"], duration_hrs: 45 },
  { course_id: 3, title: "SQL & Databases", modules: ["Joins", "Normalization", "Indexing"], duration_hrs: 30 }
]);

db.learner_feedback.insertMany([
  { learner_id: 101, course_id: 1, rating: 5, comment: "Clear explanations and great drills." },
  { learner_id: 102, course_id: 1, rating: 4, comment: "Good pace, loved the examples." },
  { learner_id: 103, course_id: 2, rating: 3, comment: "Needs more practice problems." }
]);

db.activity_log.insertMany([
  { learner_id: 101, action: "LOGIN", timestamp: new Date("2026-12-14T09:00:00Z"), device: "Web" },
  { learner_id: 102, action: "SUBMIT_QUIZ", timestamp: new Date("2026-12-15T11:30:00Z"), device: "Web" },
  { learner_id: 103, action: "VIEW_VIDEO", timestamp: new Date("2026-12-16T14:15:00Z"), device: "Mobile" }
]);

// ==========================================
// Task 3: CRUD Operations
// ==========================================

// 1. insertOne()
db.learner_feedback.insertOne({ learner_id: 104, course_id: 3, rating: 5, comment: "SQL joins are crystal clear!" });

// 2. insertMany()
db.activity_log.insertMany([
  { learner_id: 104, action: "LOGOUT", timestamp: new Date(), device: "Web" },
  { learner_id: 105, action: "LOGIN", timestamp: new Date(), device: "Mobile" }
]);

// 3. find()
db.learner_feedback.find();

// 4. findOne()
db.course_content.findOne({ course_id: 1 });

// 5. Filters using $gt, $lt,$eq
db.learner_feedback.find({ rating: { $gt: 3 } });
db.course_content.find({ duration_hrs: { $lt: 45 } });
db.activity_log.find({ action: { $eq: "LOGIN" } });

// 6. updateOne()
db.learner_feedback.updateOne(
  { learner_id: 103 },
  { $set: { rating: 4, comment: "Updated after revision session." } }
);

// 7. updateMany()
db.activity_log.updateMany(
  { device: "Mobile" },
  { $set: { platform_verified: true } }
);

// 8. deleteOne()
db.activity_log.deleteOne({ learner_id: 104, action: "LOGOUT" });

// 9. deleteMany()
db.activity_log.deleteMany({ action: "VIEW_VIDEO" });

// ==========================================
// Task 4: Schema Validation Tests
// ==========================================

// 1. Valid document (succeeds)
db.validated_feedback.insertOne({
  learner_id: NumberInt(101),
  rating: NumberInt(5),
  feedback: "Excellent hands-on training!"
});

// 2. Invalid document with rating 8 (fails — capture error screenshot!)
db.validated_feedback.insertOne({
  learner_id: NumberInt(102),
  rating: NumberInt(8),
  feedback: "Great course!"
});