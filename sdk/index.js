// TipLayer SDK - Early Draft
// This will allow platforms to integrate tipping via TipLayer.

function sendTip(creatorID, amount) {
  console.log(`Tip of ${amount} sent to creator ${creatorID}`);
  // TODO: connect to wallet + contract
}

module.exports = {
  sendTip,
};
