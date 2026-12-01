Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134738;
	b=4/B4Ub4+V/jbSeILMUVUbfjgl/7KqfegJSFCes46K2XVzOg3Gh9+L9AAPxckgM0ojheJ
	 BCE+HGRPPw8PYnR//zVHfUVzu531u+F5IL/eo5evZrdZxeHKfpjYIhC+gDc0vr4z3yPDq
	 27VK0y6buoFX+jvo85oVcFRJJCPxC06o+a3eKD9sTjOdPAXFYu47MoxugSSKfYC1E/33u
	 XtCL34a0YFwrhlkVfE92pSgYH1MlHzTJSa8DyloJZ6bNiEROUYZ7c03CF34DMYj7IXjME
	 xe1TkVcSZzPuRYjzj7jpr8HU3Fpo/c7SUqI0utOvopVIvb/SlyMKXIy1KDh3/wG+sfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134738;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FuTXk1XppFyzfgf3tZzS5GtSXuSPUdY/ESLcPeafZwI=;
	b=zdcSwDgzLkhWEePxIVKhXwYlJlz/iyxRpfa7Xe005Bj8czSic/2pri7VEwhJyO/pkeXh
	 LtncjZxkFur/q2hbJs3a3xuRY6aOBMFXw7xw+SkV8rOJaSXt3nF2WZlCDChRMvvY1Z7JJ
	 euHo9/c4zhQYCixLHpVDhsyhuhAdVFr5b0BAVSWJ9PNfUyWD1qg3l/w8nnoDn7F6IdhOc
	 rKCFNv1Nv02vgcCxKidGAqf3uLuo/QGFDm0Rz+wuoAYOEbuSb42cyawYPj1fQD18UmQoi
	 5lFDSKRAThiMG6qOLodOy2OE0qvHK1DvRlBfU8zFiNomVigdbIzT2OSFE7xIJNzEmFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbiUsiGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B056606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbiUsiGy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796134738;
	b=Mx5oBKRkYIuHVQrSvvEJgdOVOBETsWQLC0m+PJagRscl57v+HEG5yhV3MMlJrvZHaTel
	 7YMQJ1MUt3CcsNgYNjDwSZNV/vj3JZmm18i62DCSgO0geQPR+Vu1WjFm367e/+hCKkVIk
	 SMm8fjjRl5G4B0tzAX2QjyHbQIEiIXauIudkT9nAIqszhjRrgPzJr46fStBhIRIPWpExW
	 LSQoG46MIzGcNj6kYm3VUo/iTPTdGu1pZEVHS51xRx6VYnE7HWGuQ1wE3jdu4ViVfb8F7
	 qbozh2FrtmGq5z+rsoyI8n1PzL4FMxmC4UqoylCAK+dNXttkTqNRwfgIegOFIaRRsRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FuTXk1XppFyzfgf3tZzS5GtSXuSPUdY/ESLcPeafZwI=;
	b=o3E3dyKSyf6oDkMEyTl1SGQBdWzfHBNusQxZGqTcE8e1LeVCzj96hUXikDSSNF/j9lG0
	 8jPveUz20Opak9afQCtDGCig5mPi2fV9hlCnXjK/cfzOyNamZ9P9ACQJVMFPKk6Ej7P40
	 FRVPAN1x0CwXDNbPIYqxAwgf8AWNzKEg+Epwj8Q+cXozEHjJYotivXXuZL0SIO9iN4O7I
	 MQdzUXrXYPpgapRoDqiSZPnWV+EzAy2QeJB9ofppqlvyZSJBLQITjp+iI9U4Ma0ezLxR0
	 yxp+rSLYd+29W+F0RI0sRxj8mXVroESzUEn3Xb3S8jOr73yAXnLHPEBeLKvg15ahjDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1AB1F00898;
	Tue,  1 Dec 2026 14:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134738;
	bh=FuTXk1XppFyzfgf3tZzS5GtSXuSPUdY/ESLcPeafZwI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RbiUsiGy9M+/cOkSTDYTpBohLjPcNBLMnE1rTXcity4MCSi/C5DGiwRwOuvmfTYe1
	 lgDL/FNnNyC5GzmDfTUGEtGkLEAEuWbVkvAEJTFDYAwP0gkw8qyUqFtEuT9jn/6nMs
	 APTK8VG4G8nVpwoamKw+daN4+WX3uc2hgvA6ZqQr8416BMcEs6xgYl/4/JqHf9/qFa
	 xfCc4tcqeYngpNqj6DHpGMDsF3edFxdWx23ZMGg/XKWa8EWl7KBUrkXNZcOqpmwG7z
	 QIO86qHmMbE9sdzTq7Snjkt3apl+1HAzHySgQhb6EPjbYjoHPiYl5mZy7RkgxVweE4
	 Mewg3NF5fy6Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A288B4EE25;
	Tue,  1 Dec 2026 14:18:48 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Tue, 01 Dec 2026 15:18:36 +0100
Subject: [PATCH 2/4] NFSv4.1: retry a LAYOUTCOMMIT refused with
 NFS4ERR_GRACE
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-2-d2b7dff70c94@noctarius.com>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
In-Reply-To: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1533; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=/qVVfOVL3ByXXC1JsA3pGC/8blspNree0d/rkG4DBx4=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrDtdDqsequfSm20wUxcAaxltNye/KLWkv6pgdr
 VfgtNVbCa2JAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaw7XQxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzmfNA/+OaudvRrRbLOwijGQqmlQlwUegrW/VTp
 EhPLj7qE/hstT7upE6XwUGVW25oixywzZfcYw57vqFdT+0Cb8KQGiOYd0ebXHDgFY80nU3R4GnU
 L/DFE0Layd06S/Lea4FnYm2Q/Zn4iRbK5dLwTfWsMcidAnwK+yUiMTz0s4Ce0QYTILeAMLLg7ME
 KkK8nM7MAGD1m2OmJXXsY5K2sS4Iq00DkgZbZ7TzjAmIc1KvohPTeTGL6i2YX5QjsnrN4OQaiwZ
 jpze+dXdWvPqgs9+TNJnWYNLGxl7J2z+rIThGDl8g24ZWZWemYoY+22HAHB0/0lJrb1R8bK5Vgy
 aUFyjK+MP+nyyjKMFgMnsX7nMWl1ITC5udBRxrqy0GRLQEml1id2LB+TGNYSH1jiP4zQAKPDiCA
 ShQwgNcoCIVZp+ZCX93/JIyRulFW8VsOuAkw7omGfmfWbNAC+kJSL6Mutod7+acgussiQoIHEWs
 G1M5u/bahaL43mn63IP6JjOtE6ZpB9xtmyb3lGIA5yOzkMdZy2x6bma8RDqedLs6iPC2alpHGHA
 SJRbamh4rgVngkPFBqY1ZtQEtb4KNe49MnoXBGIiFW5ZEVDUt5BhlhFH0qmWy9uwV40dA6diGnP
 VUrxwBQDDW0M3XeV3hiHiEawqLt19JGdXtsdu1JsEFw8zf84pEjQ=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com
Content-Transfer-Encoding: 7bit

From: Christoph Engelbert <me@noctarius.com>

A server in its grace period refuses a LAYOUTCOMMIT that does not set
loca_reclaim with NFS4ERR_GRACE. nfs4_layoutcommit_done() ignores that
error, so the commit is never sent again. Commit f770d34f7112
("pnfs/blocklayout: report data lost to a failed LAYOUTCOMMIT") made the
block layout put the extents back and record -EIO, so fsync() and
close() now fail for data that a commit after the grace period would
have recorded. Before that commit, they returned 0 while the server
still had the blocks as unwritten.

NFS4ERR_GRACE asks the client to try again later, so take the generic
error path, which delays and retries the commit as it does for
NFS4ERR_DELAY. A commit of a layout granted before the restart is sent
as a reclaim by the state manager before the grace period ends.

Fixes: e59d27e05a64 ("NFSv4.1: Fix layoutcommit error handling")
Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
 fs/nfs/nfs4proc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index bea74c922655..ea7bf329771e 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -10089,7 +10089,6 @@ nfs4_layoutcommit_done(struct rpc_task *task, void *calldata)
 	case -NFS4ERR_DELEG_REVOKED: /* layout was recalled */
 	case -NFS4ERR_BADIOMODE:     /* no IOMODE_RW layout for range */
 	case -NFS4ERR_BADLAYOUT:     /* no layout */
-	case -NFS4ERR_GRACE:	    /* loca_recalim always false */
 		task->tk_status = 0;
 		break;
 	case -NFS4ERR_OLD_STATEID: {

-- 
Git-157)


