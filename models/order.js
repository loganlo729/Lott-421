const mongoose = require('mongoose');

const orderSchema = new mongoose.Schema({
  customerId: String,
  items: Array,
  status: {
    type: String,
    default: "CREATED",
  },
  total: Number,
});

// Async method simulating order processing
orderSchema.methods.processOrder = async function () {
  await new Promise((resolve) => setTimeout(resolve, 2000)); // delay
  this.status = "PROCESSED";
  return this.save();
};

const Order = mongoose.model("Order", orderSchema);

module.exports = Order;