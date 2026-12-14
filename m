Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260408;
	b=oJRbVkMnsnrHOzbZ12YHDhAmoutnwilP3YwoCCRRxLY+j1wDXDPkvwXjVpvBAowbJKjL
	 o0XV9XlNAs1ldJAYFt8+aBXWnXdHh//c5BQ4fRazS66pQv2RRcWFxs0ea4XJSTf1V/tpx
	 eeVYOUEntVaxTmQSQ/0zSmAIF9qg5gL5tGL9pqljbURG+3VDDHfQyV52T9zt9zYV4A/5W
	 nCmOZNKm0UJLMhLlX2DorsArvegFeTsOJQ2lLSssJ0LvsXO/e/4+XMnUdyyQEZoSPAMdk
	 ByTlNJremPNS5bkTrUF0IFsPAgH9DqUXtBqT0jBKXrtahuCu1wiG73RBRkBNnPO6O4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260408;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fAf3MdidNH/cbSlPBuCLjKRT++BBKGKWvNdwHv2HxaQ=;
	b=hgEnXE573vU3Juye7c5WsXd4ngHvu8iy1aOeKjVnZC7SiczT5+LYdxwq+/gyo49GxwZW
	 F26Porm4ihl7v+KeQ6atBS1J995tSFG5kmkWTK17AFwF4cbThrkOf/HZK1JeF3H3QEoPw
	 Jy4SKj+lfn55/4oPCVffBPs1XCWHJXIor79VEhfkIlfAaTMLMiTlQ7cSbgDxnrkgZjCVr
	 XvWkqdfKEjNUz26GF/WMTYxAMeBogRMXC/APUh6nB3ep+sBHxDNbXVt2OcpT4rt0fMYUu
	 zgaIxPxfAAqBWwzivJ/jGZpcAHq3MH2xl3/aTqqLLJxQxDCAR1HLxRiYI/qbQfX/Kuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQTMhsCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4A3606A329
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQTMhsCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A571F0156C;
	Mon, 14 Dec 2026 15:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260408;
	bh=fAf3MdidNH/cbSlPBuCLjKRT++BBKGKWvNdwHv2HxaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FQTMhsCqTveXLdZNrQVNBQLHi7vi+JXfLYEbRZAlS2p9JeCSPMN+ZVEgGwCWZJAlC
	 jnD2Eo+6Hw322ex6XGzwDhxViyiy49pcrhRHhXGCOv2Leu5mjqUjveu6hlNewSx6G6
	 CqR6+vQELnq+nLcncJIYX77qGRrL9M0RDY//A/wiNhr7MtNxCD0mREW/wvI69QfLgY
	 XMFObm+Z71EIu05CHGvvJybj7t4KqZ8j253QG7ixLlKixAms0GxO2z/icnUDLr1qj+
	 ZCQDKL0+vglgBFgYHXQeFxaqceud9HQ0BizUnTcMdUYMq4qf6K2UTGp/yQOkFoyide
	 0UfSDIHYODZ/Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:42 -0500
Subject: [PATCH v5 6/6] pNFS/flexfiles: tell nfsd which client a LOCALIO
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
Message-Id: <20261214-localio-deleg-v5-6-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2429; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=jUUB+3A6hpgbvP5sTZiUbhxP97MCZ9wiiQ5nQBd6VFc=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARvCketgmU28Ts8+NO9k9lp5iaTMW6N41enI
 aEuePE7h6yJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbwAKCRAADmhBGVaC
 FXNZD/9sDCUh1cZPimDrGMchesNMjpFmCdZZPe3Qd3T4g+YzrHxTlHaTuT5h3rdnnHkMVWomdV1
 h5bcEbaRrGxyEf8qhil7QPzMYAa5XK+iurCEaJ4PuKDH7OaBI5pNBA1wrW79l25hRuOFeNF1rT+
 s3wCHvwh0VQilBLyvYmU3Z/m7uczD/t7/W7ribvomzYydbs9Vyod3Rdz5Vi8jZTSlTMmWgUhDXh
 CVNInBUp8HGTVKrxSJM7FWMMNczT8+O6UdPqpkoyxj4XcDOopAHq2zWwqdCVe7n3Tiv4nFzuJlv
 N5kAz/EYGAkqIXgTWz+OyjRcAgJlRTrjPuug1mlqoz0FFunNNj4EvdyJ6eYGBmFwcISnrFqBEkE
 /G05vPQvJp6uCd2Okt/6fEFSH/S06YTJwLnY+Jr2ZmgTsZJYY7sTvfhBisj3XZPo4UizyzCbiaE
 xe9BPKgYBWDoVlJDpYy+6rgXUtc5Sc4GktOG9wit+uzOJZv647pakUI0i+hAOGhIr3j3Ei58ilm
 Jzb9ZmyLH5lXC+vcMqhpDQXQ5KO1iSPk2PHpVnYlrOtymULBQlgNNbTisdHwBWVOpcrAPw/vWNx
 uL0TmYNdPA33/GPpIs20KANBh+kysnT/Nx4j1TL1VMfvxVxdC59aVcLb0CWWN9rCSEoQzEGtLjc
 zBycphDJOHjouyw==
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

That check needs the metadata server's client to have been LOCALIO
probed, and nfs_local_probe() only probes AUTH_UNIX clients. When the
NFSv4 client uses krb5i for its lease (the default when machine
credentials work) the NFSv3 data server client can still do LOCALIO,
but the client ID is dropped and the delegation is recalled, as before
this change. The same happens after nfsd invalidates the metadata
server client's LOCALIO registration, as an export cache flush does,
until that client is probed again at lease recovery.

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

