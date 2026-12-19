const RPC_SOBERANO = process.env.RED62_RPC_URL || "http://127.0.0.1:6262";

async function main() {
  console.log("Iniciando acceso soberano Red-62 en", RPC_SOBERANO);
}

main().catch(console.error);
