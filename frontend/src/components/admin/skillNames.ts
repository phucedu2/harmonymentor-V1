import { useEffect, useState } from "react";
import { api } from "../../api";

// Góp ý thầy 02/12/2026: giao diện Admin không in mã nội bộ (vd "interval.naming") mà in tên kỹ năng tiếng Việt.
// Tải danh sách kỹ năng một lần cho cả trang Quản trị; chưa tải xong hoặc lỗi thì tạm hiện mã để không chặn thao tác.
let cache: Promise<Map<string, string>> | null = null;

function load(): Promise<Map<string, string>> {
  cache ??= api.adminSkills()
    .then((rows) => new Map(rows.map((s) => [s.id, s.name])))
    .catch(() => { cache = null; return new Map<string, string>(); });
  return cache;
}

export function useSkillName(): (id: string | null | undefined) => string {
  const [names, setNames] = useState<Map<string, string>>(new Map());
  useEffect(() => {
    let alive = true;
    void load().then((m) => { if (alive) setNames(m); });
    return () => { alive = false; };
  }, []);
  return (id) => (id ? names.get(id) ?? id : "");
}
