Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908240;
	b=Tg8EoBawS/a0Ka0KQDYucHQQc9XRDGQuiCjx8TxYuzcTmWkF+iEaWJvMsEae4S0bn5Um
	 fAsGzMJyg6WksDGXMDB8JTbzap0YaBH+ssZCKykHDU01yh4bXgLZdq1c4XTF9VFf6XHtD
	 6CUqZpV5/MdVlvijb1UVN06eZny3wQ8L5uGXUN0PlgLI8qVPUHzFWTgpFE+hjH03oFD6g
	 EnKXQMIMkqCw8FUZjLX0ud+30nBwoSfhP/ARwew6oQhZxFrHt6jkFdPoD+TbL7JP/0gwT
	 J5OVV/UBw1gUH4DfoE/WfBPh9KAJ/wjhII8WDdC34SnARboTp5hh2J766zuazM9Bx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908240;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0/Nvk45YnrTLKlhk3kP5Na3aCat3gtIXz3Vwce16XY8=;
	b=nkeqRGxswR1/XXkVS5nqFq+79JdNF4H8IXb7uVd/FiMCePrUzk7JiuksG2/nKMV7hzly
	 v7QRNym3H3wqS0R2Gnrskx5qh3ZJKWiUPrB0g8djWCwUpNUWAB5tDW5rX7a2vKQWVayr4
	 1PBcGClwOrhh/ROUIH/y6xDginbgoVAg05EkXBZUxT8NPmRWuAi6TOf3Yf321oihStgXM
	 rL0uF7p2KoDF+z5NmrC7VnF+9P7QmFMxgmMtCnBIHhS+pM4K2wPif6BPaFogSd2nXu+av
	 Lb9qCErT+5hnVs3LH93Jf4zmkdvK9sv6mkgP9JfE7n/YYsbcfkyrd9D2lPFJKwhjc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPfwkwXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B596606A329
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPfwkwXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5ED1F00A06;
	Thu, 10 Dec 2026 13:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908240;
	bh=0/Nvk45YnrTLKlhk3kP5Na3aCat3gtIXz3Vwce16XY8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VPfwkwXIO1DOCT8wX5O81CxOUk1/0DQscL/oj99oxXIbWG4blV7QVwRfW0t1lc/10
	 h/HFuwycIehJPiDzQVZ7RVYp1Aev+HVwTGtayRFXFaHbQIsxj18hNJWulUU+YQpcrc
	 1boih33WNgLzcxFA65t4T6AYJxRnek3XAsxilGZKUzzHudlbk0T6AxAulmqfEnpk4n
	 fI5Tgb9x93/BUKjBFp8qwDbs6Pn1AwtPL9Dkbhi3qqsJKCSeeMoOOIqTDf46+9yHCK
	 dTGO5/En5T6BSipE4qzVfeFppJUbY8DQso3VbuH8iLynh3SAMvd5oKd540qh/kG4I2
	 jQn/IykCx4xcA==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 10 Dec 2026 08:10:26 -0500
Subject: [PATCH v3 3/3] pNFS/flexfiles: tell nfsd which client a LOCALIO
 data server open is for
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-localio-deleg-v3-3-e5f34f53310b@kernel.org>
References: <20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org>
In-Reply-To: <20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1890; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=lDsWVdmK5MNNtPwe0teNoK4w1QRUhY6zpF8pFZMne/k=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrGqTKMNgbnRryU1Oc+HhgmpEZ+ABIscAsntj+p
 rtC2Cd2pl+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxqkygAKCRAADmhBGVaC
 Fc25D/91vXZCKORnR8vepkvSEBXaeUZ06A5wTBOCPVa3xpaCxmJ9CMln1rciudHHDPMvjZ970gd
 1pNCjuPtSYQqe9dKBuSlZvcUtk5x4MkDovnhW0oDFBQC/hoVrNAWpaI4K6Uvd+N6wxcpqN7zSqM
 0lG0/M5ByND5tibY34Vi1xz/FALBiXtGgGa9h0Tf3a68LH+T7cnUMWGUpBXTAce0VXadB7oSPbv
 iNeOzlkT1kqme9VZNrvQrxkhbI0uaTqIoM+dVCE93p+hrsL1kezmpWHdtvRh+C8yyV9Gh4HZnHi
 FgBJ21+sfr3FKCS2nN7WhkHCulr8kP7aeXopbxcZ+DWlJDG1xf4YW1DGgOn32whS6GOC5kIAKvQ
 jh0ur8hjjdCnf/KukeFEBc6TVoOukTZk3dNaj/QSuY42HiGJHYT0xes286l5I5rVU88M2i8eO6W
 +ek6LBpb245A6mYfxdV0h4drTVfdTOX4yCRhhkLNj70HyytcMqHknu00fFl01QR81pttmwr0+kv
 cs37QZ6niHQ/1gYpngrp3RRJ4DeAUAHDmyGWcoISRux1ALlEY0VRieXvRg3pGBXr/i9Vs2a1TxK
 O8lNQ3Vbi/bl0diX6UIYDgQYy/RXzmqZhIe+KXOpV3qJwhqPFmQMwhoN1GEbA6+hY76Mgs/O9ar
 +Y5aimn2VEVbK9g==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A knfsd that hands out flexfiles layouts names itself as the data server,
with NFSv3 and the same filehandle. When the client does that I/O with
LOCALIO, the open goes through the NFSv3 data server client, which has no
NFSv4 client ID, so nfsd recalls the delegation that the client holds on
the same file from the metadata server.

The I/O is covered by the open state on the metadata server, so pass
that client to nfs_local_open_fh(). Its client ID is only sent when the
metadata server and the data server are the same local nfsd instance,
since client IDs are only unique within one server; otherwise leases
are broken as before.

Fixes: d488b9d01fbc ("pnfs/flexfiles: enable localio support")
Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 8ed5f96e9706..055527b9d13d 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -172,9 +172,16 @@ ff_local_open_fh(struct pnfs_layout_segment *lseg, u32 ds_idx, u32 dss_id,
 {
 #if IS_ENABLED(CONFIG_NFS_LOCALIO)
 	struct nfs4_ff_layout_mirror *mirror = FF_LAYOUT_COMP(lseg, ds_idx);
+	/*
+	 * The I/O is covered by open state on the metadata server. When the
+	 * data server is the same knfsd, opening the file there must not
+	 * recall that client's own delegation.
+	 */
+	struct nfs_client *mds_clp =
+		NFS_SERVER(lseg->pls_layout->plh_inode)->nfs_client;
 
-	return nfs_local_open_fh(clp, NULL, cred, fh, &mirror->dss[dss_id].nfl,
-				 mode);
+	return nfs_local_open_fh(clp, mds_clp, cred, fh,
+				 &mirror->dss[dss_id].nfl, mode);
 #else
 	return NULL;
 #endif

-- 
2.56.1

