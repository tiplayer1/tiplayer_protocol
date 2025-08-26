document.getElementById("tipBtn").addEventListener("click", function() {
  let amount = document.getElementById("amount").value;
  document.getElementById("status").innerText = `Pretend sent ${amount} ETH tip (demo only)`;
});
