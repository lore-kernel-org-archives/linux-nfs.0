Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874740;
	b=XSzx1u6mrle6NhQEEhODY8if47W1SU2Jh7noPHOW/hNZH8UcIiF6iJkDCNMEAJb34jci
	 Z/y675jP0cxwFeDr2geltN9ppTDrfBxgfKdonsy2t/O3RsTPT16xxJGKlVN8eFmB9MZrC
	 93H5mjrIINlghp3n8Q/pwRb8WUPlyGy1YjvAGuwh5tFCJhtWq9oosyjsCsEsTOn87Yy3e
	 ikt8nw3AyvJUIrgq63PwnUhVVeErLOFtEpZgK/qU/q1V9b5IcAgpRPMhGtMgYjMMw8eps
	 fPubcQOazYs8YV2/p7z55FlXKhtd1aigzuy6wOBVgZHaWCJBJcpKVAmnRZwugSbnNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874740;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qaEXLmE9E910fdPUMrxMkUXhUmz7618dN60VLZAvdKI=;
	b=wWs/cRba8DwTMmDBA3Jt3aAwCcoEpq9reeC62n1JOvik19PZoE23E4vwAgb6SyVOYe16
	 98zExRuj4SlB9PMBo8OxPzZZ0jm3IvWegx7f7rMdb0gf6zgh4WfJCGLDq+BisIP1yn9yo
	 VZuHlDIqcuKRhzIMcpPIJwdnz7f6kTjRHgyjjMuLTs3CK/i/bBfc/LotTYgmLKbo6VHgd
	 ofjUmjyJxLntLJdovN8HxEXn4o3vkbcHN7Wjbh3Rk0oTF0HpH4EN2GhWQwDedtbZ1dTeN
	 0QK7xs7V8TKgdz3XUJu34U20oPNniabM6ToBtt5ATVGHSrEN1Nf61gYNAPqO6vTMYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6bvSLum;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC8C606A683;
	Sat,  2 Jan 2027 07:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC8C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6bvSLum
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qa
	EXLmE9E910fdPUMrxMkUXhUmz7618dN60VLZAvdKI=; b=F6bvSLumlRHnevceje
	vpR5I02E0QFc6SUBAuzj7rQurdbCvcKomNJk/DRvBanR/43rs2sBCh8R0knMITEt
	xzU+Ynvabz1PoJjfIHrrWdQ1LfxybP1/61olsh/iVCXMUTaqlzxdHEmM3WE4ATmK
	bn8Z2tv3S+RHbK9rOCxwaxyiU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHzXlApjhrcr_xNg--.6307S2;
	Sat, 02 Jan 2027 15:24:49 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: cel@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com
Cc: trondmy@kernel.org,
	anna@kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] nfsacl: Release allocated posix_acl on decode failure
Date: Sat,  2 Jan 2027 15:24:48 +0800
Message-ID: <20270102072448.3208908-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgDHzXlApjhrcr_xNg--.6307S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWUtr1xKrW8XFWrGF47CFg_yoW8CF1rpF
	97Gr4qyr15AF1I9rykZ3yrWFy8C3yvvFWrXr1jgF1xArWfGr1DAF4Utw4FgFsayFWkuF1j
	kF4Ut34DZa1UCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXb15UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3AGiNms4pkGjeQAA3n

In nfsacl_decode(), xdr_nfsace_decode() allocates nfsacl_desc.acl via
posix_acl_alloc() while decoding the first entry (up to
NFS_ACL_MAX_ENTRIES entries). If entry validation fails (invalid e_tag,
uid, gid, or e_perm), xdr_decode_array2() returns -EINVAL without
releasing nfsacl_desc.acl.

nfsacl_decode() then returns directly and drops the stack-local
pointer, leaking the allocated struct posix_acl. A malformed GETACL
reply from a server can repeatedly leak memory on the NFSv3 client.

Call posix_acl_release(nfsacl_desc.acl) before returning on error; it
is a no-op when nfsacl_desc.acl is NULL.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: a257cdd0e217 ("[PATCH] NFSD: Add server support for NFSv3 ACLs.")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Note for stable backports (<= 7.4): prior to commit c29cd2dd30ae
("nfs_common: Remove the unused NFS ACL stream codecs"),
nfs_stream_decode_acl() had the same leak on xdr_decode_array2() failure.

 fs/nfs_common/nfsacl.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/nfs_common/nfsacl.c b/fs/nfs_common/nfsacl.c
index cb43fa203a2c..a23b961c854c 100644
--- a/fs/nfs_common/nfsacl.c
+++ b/fs/nfs_common/nfsacl.c
@@ -291,8 +291,10 @@ int nfsacl_decode(struct xdr_buf *buf, unsigned int base, unsigned int *aclcnt,
 		return -EINVAL;
 	nfsacl_desc.desc.array_maxlen = entries;
 	err = xdr_decode_array2(buf, base + 4, &nfsacl_desc.desc);
-	if (err)
+	if (err) {
+		posix_acl_release(nfsacl_desc.acl);
 		return err;
+	}
 	if (pacl) {
 		if (entries != nfsacl_desc.desc.array_len ||
 		    posix_acl_from_nfsacl(nfsacl_desc.acl) != 0) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

