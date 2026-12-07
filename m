Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646583;
	b=zrPsuVyvDGA0NFOQFFydGfw9ObzuOU2hSgAGggd1Gh647v+zcsx3PtlxaEjlaBfbGoSL
	 /QUEuV3sMcmNjhbQ9kOJjFnlRgM0HuEZ/WrRSijJYl/0GIi8Eoc2mTOGFB9aqcVremb+a
	 892y5cR5FMG4YYluFPVjJCMwe7rQfREZoO1r4LCZp4wR6aHt/lUP6/WsFPMkNnQuKkNaf
	 DFHHxP0Ym6H2Z6TklbajcnMI5lGoYsq7WXcaiHlESNsgQ0shyY6q0oeVPeiXnVEWAQpSw
	 MMUXYSm3kT4N7hPeOrU8N6QgfDBXRrqtJKoXN3Ojgwra9y9mQzG/H3iTUjcohVdFV6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JYnkkqA25epS6JsPG/mZTytVYAZYqOJMzu/SzIcaoiE=;
	b=NH518r4CE+A1IirteuY8TlARYLpKeK26oOEWofmtNFjuM0PgLPS45qgecPv+OCQIDaoh
	 WaMhjWvNSvhJDEZWEFvZSP9E0jXJDzof2nk/qnCJXpIUL5PmrqVkGy9KIRKA/Vorufr7w
	 pXYLao2rEJ716Hk0n20uffnzVFKVtjX5n5b5FnIhBW3ccGusCN4bKmogGdtg7VOaPHlOG
	 RT6x3BVhT4XdhwDgTWWUjGfOgIr+KZiXSvlysqfONqmiJLZkMA5l+VMC5LOTMTbZBwn2Q
	 nGXwQkqyadf5/AHhIJA3xJfS6zaiFU1m4hy/yVLpDH0riF8PYSfRAYBpbLP6QSg32Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHxco0l8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D6D606A333
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 12:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHxco0l8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646583;
	b=U7zG6FJPqqU6A41qaKT6sGKDJv8jEgqL04hdNDxKJS7iF6ZjBhvmXz25SakpoJvluu9N
	 kz5FahJy/GhgB+kRVL+qhVQib0S3LR2+zri2/+CXekk1T2/swB6DfXneMukQKH4l9Lc7N
	 xhnRYOOBDjf2vw+qn+yTauutST3ocONmHCTZD30iytUcX/db6RpP69zbWY0PmDCVltuAx
	 0uQlGWDHYd33NDfw/V166OWfNZ9Vvu74d0ss6GKuyx7OF1pcU9nSbWhzqw0vdl5x8EcRe
	 ZXJr7Y/GoOHO990C/X0VxqJZkX6arkFpuYLdCEjrDLRyE0YiEBJjwjfaI3aUePPKDWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JYnkkqA25epS6JsPG/mZTytVYAZYqOJMzu/SzIcaoiE=;
	b=cBHEHuArEvB//jpH1ZZb26OeTDVNMOfrJiRhE1jTVBRDxqfmJbNSnq+Pa1euoIE/jzG2
	 9L4qRn+esWrkng7TMwXRnLJTjt5eOq/ieUf+FvxubIstxiLI+Ii+tybW1D9qD2Whj69YB
	 zXtHqcuI8HiW/h6/rsxQkd5s5+MMadFFwVcREIt/hc/0IJHzQ+SOv/CQ/fWOgPO8Lz5/0
	 at9hsVlr7otcl1rrOZFh1CpLrUzhaNyBOOVCrYFBFgUURBuzeyOzBh/NOtCuNXYOKbxgS
	 egwZXZMt7jCJ1dqVmz/QRhBu5DkTmXvtWIkkVMQTPQ7p0cZMT0kpHstakTpGy3pGSGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C73A1F00A10;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646583;
	bh=JYnkkqA25epS6JsPG/mZTytVYAZYqOJMzu/SzIcaoiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NHxco0l8FOysSVBbTT62OqlnI69O+JHAIoXLrwGrjjylVSvTdNR/uMY6u8UcN6+WZ
	 cZoqgA8OPKiPpuehfJ9Yo61gDsgfYnQXqC6+7Khg7HspBD3mWRZe9jTK02LO3F9cvz
	 SfSNT4ogo7OcOo7LtfSMJeOVechsGP2zDe+t7NE7oLD9asI57kUlrh0jaoxHR1vUjA
	 dVqQ3UnAdecXwRUdzzlyQFsxSN97AvTgYIO3cbN3QbxOmEARDM6tgnNz4yEOMonkqj
	 XbGiOuyqcv+s/zfA4VjCcSn2IWSvPRWp8PHYjg9qfPYEH7hiV2qmuuBkGVyZuU7W6A
	 GrjXCnQEfcNQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FEB050CAF;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Mon, 07 Dec 2026 13:29:27 +0100
Subject: [PATCH v2 2/4] NFSv4.1: retry a LAYOUTCOMMIT refused with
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
Message-Id: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-2-431666b0df15@noctarius.com>
References: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
In-Reply-To: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Fred Isaman <iisaman@citi.umich.edu>, Andy Adamson <andros@netapp.com>, 
 Alexandros Batsakis <batsakis@netapp.com>, 
 Dean Hildebrand <dhildeb@us.ibm.com>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>, 
 Trond Myklebust <Trond.Myklebust@netapp.com>, 
 Benny Halevy <bhalevy@panasas.com>, Mingyang Guo <guomingyang@nrchpc.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1578; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=UqM71l9okTxeC7VzAW2Je5SodH42pA8OE7Mu/o+jqEk=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrFqawDofSe0vjSMmPi4/TnmQSNJjHDteFP3Glg
 Xt88xYhqXKJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaxamsBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzkuNw//egdejZMcLJngNwwSIL+KpwXOeHvWxHe
 BfkNxPW1dUhGvPzuJ8joyifu2qXyEhM/G6HjWqxjWaMSMsZVckXWB3Dq8mAdyY5ESlOkeG5radb
 zpSjeCVxZN0aH/2QaPzY19UE9j99rVVudxXRu9t0e865XA01HgBbjsJlquESenxFOWcLBWpcze/
 0PhBkmwXMu5ziVmRsjR5pM339+JnSwvWp9qan72e+YL1mU+S9bm8gy8+IyqfcUhD5S1ainQiLCO
 KtMdWXttSZOpTB4qEacv8a92EdmRkapZVWyGztESzjsNB3xgLZlvy5QSORBOUNuCQ/jFhCmZX2g
 zp8IryCZAelSHD/Dp2A8/hLIV4qjjQPBeVS/AA4xWVxbBHfCTI+W9qoRaYCAApU7hcy8N/36+p0
 TTpHi+lRZ+9m5kLmayuaKOxIbBXveandhARBnLPOUxmpFQocObtJGxGuxTltv8xJCcjYofWUH22
 UUfOaSNICDuGp7WUNc6NGwHZ6aJQpzPisjEW+VPxvQGQwtY1Jw2bv3iFf5R+uwfFRH6+EQgjtul
 yDfJq7uX9dpFIACbo26xlaunRlr17Oh7NROi9bR7pnBG9V8nKY8JTNdgU8vycY0QxKILhWzpZ3B
 8KISnMefNVglM9MdRV1D3vdi6RdZalzORGU1lHH7GvxaYrH8AYWY=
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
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


