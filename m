Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017847;
	b=OwcmPRnC7FSvg00PnPb3nrGqCm2UJlyU0G1+cNVdG7UaBE9ZN6JwNykTjwEAKOzoEZVB
	 X4C3kvOSR00pf3eQdXe+SDZ7MatqUkqvqlJFSSZ8Ah7bKicSWP4s/scUpmlm73KB1YVIY
	 0FAEzenOYDV5uErYJjsUwLqdgY0GzeunvbGEhRGhVrZu2GMLLmQ2es/1DKJtXC6M2SGEZ
	 EbGJ4bSXb+kB1kzrRHNGl6yFrmItS0EjuMiUChTcO9/IyOlSUR+WdelrAelwd3j8G6aoH
	 jOpbBKBxUc49ewVvmI6hApUZd1LsEhGUXAzVGOgv/eobVvumtYj/yVrq1uWctuYwfaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LEuASTNUS7caXlFrPYUeMj3NtkOuAd95H6xXyPqFQi4=;
	b=GBKQfpxFSaBva4qOYkRsu4mbxj282JuNjT0lNzPpRCx+qFtfhiUKuoFqkeh04JljVq+O
	 b/NW/D+B7EVl4VlFjXnsed/Fih7fvWBW7A0WozjFqFXleBR3UFTXFUQH29/cjnQdoykRt
	 kbE49awyDg76llsESutEFaxcci+DbOkdLVWknfMrYQ/6LDDDAEZf9uMXVu+Qy6dHwzVFN
	 Sz74s4BYjZ/INck7kBbUK80rxIG+IhECWBJU8um7XmyhQbY2Jhi5YA8dO1497ztkPga3c
	 PT/x654TgYht0YaK8YxzkgCH/jCBKpzb6Ja96pOdUVAU8nFqTMcHc+TAnYZpBSLRzVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnY9KSdx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56542606A33A;
	Wed, 23 Dec 2026 09:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnY9KSdx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798017847;
	b=f8cJmDuysHXz5sXltU0xFDiKr9QUTHJu9PkRjj7zXykrM8CdB3ZjLBsm+JAp1BQb8X8i
	 ogizIs2VWlIri5ar69EmZkjFu/QNrfw6JtT48JS3CG4hG/btEpXzdLchOwEF0dMPeNvpF
	 Nxm4QPAuvNtDkpCYdN9fBJ9cARQtqK8D6+njJXyrekm5QhkmbE1v62Nw1zevBVtx3kulz
	 5O/r3yBrF7pAomx9YQE2MgHByz35vZk9XU/iyBAH1f48AO7m+43RrMrdWnDELGS5DPcvt
	 xjEGh6Q9PlXghxg314uqUCOFdr9mHTxrZ0Zl4GppO7p2T+LUKUycgALvywrgiGC55Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017847;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LEuASTNUS7caXlFrPYUeMj3NtkOuAd95H6xXyPqFQi4=;
	b=e8X0X0ykxfHtPqjfDTLzq35j48jcw5+pVFIo0lhqTjo8vM47qqiS4mttI+knIG6zHJbV
	 ftR3wEegE2gA6lVf2qSetjxqhVeSIA0qLb9vDV/FeXyi6zyWP4OdKE4UiJrYq1XQ7Ab+p
	 wJVzQbTkUbCCQLtQ7Ni86KwXUF1sniMuZEtIQROuQ/4dhc602VI+eZuFMFczlnrhb+m+q
	 G7pHkpyb0Oy57CAXlXxnejRo5g2If2gqvfqBXhzmkBt/TM9TmcVppoCc8anI7roi4VEpf
	 jU6EN4C9mG3I3E//FLBJmi/mQUilR/IKHEEgerHDUw2wacqpPlT1KrspXwkM0tHjUqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6669C1F000DE;
	Wed, 23 Dec 2026 09:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017846;
	bh=LEuASTNUS7caXlFrPYUeMj3NtkOuAd95H6xXyPqFQi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OnY9KSdxx/+gvamPGhwNEebgdQPab2iDeO7IzQVuikmhPpBzriTZbrlGzu43Iu/js
	 FTf9wteQBPqW9hx2A2gk9r7rH5n5qgcENbHlhRpaTsa+jsRp8Drip388zwPMhfM5S7
	 tnlTsBiXPUfbMQuCW+oVmrJs20NfbKEPGTfGQekgwxfyfS76uMm1sLIAGPWei/9WQd
	 gYIyHopCWCA2enBiTyqXfg9RcOsm0vZErxOMChmu/RTsfyNvupsBhw+FpKkg6EuytF
	 tXkOTU8mxw0x4zdq5//QgnxxmsxLGbVUmyyfBMhUJCV6QoYG97+bkDry+ixIk7AlH0
	 RnVLxAf7YLkNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E20E856EFE;
	Wed, 23 Dec 2026 09:24:05 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 18:24:07 +0900
Subject: [PATCH 3/3] nfsd: ask again when a layout recall gets
 NFS4ERR_RETRY_UNCACHED_REP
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
Message-Id: <20261223-nfsd-layout-recall-lost-v1-3-8ba00d1a531e@samsung.com>
References: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
In-Reply-To: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798017844; l=2305;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=/ij2a29nShEkiz1PO2VmLTT0d2RepftBPPol1v194ko=;
 b=t+AecYF9xCPEqK3jnYiALiNViljKsT++cxiDyRSi5L7dPkqHPzlQMj54BV9yhvkRfPl5Ie5H8
 1SGrMwWvSFSD/Gu5yeuI2yBcYZzKO1s8gXaMIzuenA1wkJLCf8aBwcq
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

When the reply to a layout recall is lost, nfsd sends the recall again
with the same slot sequence ID, and the client answers
NFS4ERR_RETRY_UNCACHED_REP. nfsd4_cb_layout_done() takes this for a
client that does not respond, fences it and drops the layout. With the
default lease time, a client that stalls for 20 seconds is enough.

The error does not say what the client answered, or that it has seen
this recall: another callback can use the slot and sequence ID first.
CB_SEQUENCE itself succeeded, so the next request on the slot is a new
one. Ask again, as for NFS4ERR_DELAY, for up to two lease periods.

This needs the previous patch: nfsd marks the backchannel faulty when no
reply comes, and a Linux client then replaces its session. A recall that
finds no backchannel at that time would drop the layout without a fence.

Fixes: 43b02dba110e ("NFSD: Retransmit callbacks after client reconnects")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested by stopping a client VM for 20 seconds in the middle of its
O_DIRECT writes, and truncating the file on the server. The base ran the
fence script, which only logged, in 8 of 8 runs, and the client wrote to
freed blocks in 7. This series had neither in 8 runs.

Dai Ngo posted a patch for this error in 2025, which ended the recall.
This one keeps the layout until the client has answered:
https://lore.kernel.org/linux-nfs/20251101185220.663905-3-dai.ngo@oracle.com/

Other callbacks still end on this error. The laundromat revokes a
delegation whose CB_RECALL ended this way.
---
 fs/nfsd/nfs4layouts.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index e3bf39d628f..d7930799f44 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -1010,6 +1010,12 @@ nfsd4_cb_layout_done(struct nfsd4_callback *cb, struct rpc_task *task)
 			trace_nfsd_layout_recall_new_seqid(&ls->ls_recall_sid);
 		}
 		fallthrough;
+	case -NFS4ERR_RETRY_UNCACHED_REP:
+		/*
+		 * The client has seen this slot sequence ID before. That may
+		 * have been this recall, whose reply was lost, or another
+		 * callback. Ask again with the next slot sequence ID.
+		 */
 	case -NFS4ERR_DELAY:
 	case 0:
 		if (!task->tk_status)

-- 
2.43.0


