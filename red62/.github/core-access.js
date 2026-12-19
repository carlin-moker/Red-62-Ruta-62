const RPC_SOBERANO = process.env.CJ_RPC_URL || "http://127.0.0.1:6262";
const MAESTRO_NODO = process.env.CJ_MASTER_KEY || "RED62_LOCAL_SIGNER";

function crearClienteSoberano() {
  return {
    rpcUrl: RPC_SOBERANO,
    red: "Red-62",
    gasNativo: ["CJ", "CGL", "CJB", "CJLG"],
    signer: MAESTRO_NODO
  };
}

module.exports = { crearClienteSoberano };
