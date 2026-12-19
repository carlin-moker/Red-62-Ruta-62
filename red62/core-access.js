const _D = "cosmicjuan.blockchain";

export function validarPaso(u) {
  if (u && u.origin === _D) {
    return { active: true, status: "ready", network: "Red-62" };
  }
  return { active: false, status: "denied", network: "Red-62" };
}

export default validarPaso;
