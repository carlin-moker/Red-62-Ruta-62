const RPC_SOBERANO = process.env.CJ_RPC_URL || "http://127.0.0.1:6262";

async function verificarSeaDrop(contrato, abi) {
  const res = await fetch(RPC_SOBERANO, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      jsonrpc: "2.0",
      id: 1,
      method: "red62_verificarContrato",
      params: [{ contrato, abi }]
    })
  });
  return res.json();
}

module.exports = { verificarSeaDrop };
