const RPC_SOBERANO = process.env.CJ_RPC_URL || "http://127.0.0.1:8080";

async function consultarSlot(rpcUrl, contrato, slot) {
  const endpoint = rpcUrl || RPC_SOBERANO;
  const res = await fetch(endpoint, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      jsonrpc: "2.0",
      id: 1,
      method: "red62_leerSlot",
      params: [{ contrato, slot }]
    })
  });
  return res.json();
}

async function auditarSeaDropV2(rpcUrl, contrato, abi) {
  return {
    rpc: rpcUrl || RPC_SOBERANO,
    contrato,
    abiCount: Array.isArray(abi) ? abi.length : 0,
    estado: "SOBERANO_RED62"
  };
}

module.exports = { consultarSlot, auditarSeaDropV2 };
