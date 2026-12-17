Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514942;
	b=nsTRwVYDJ073MSbLGN2kouZV7d1oRorREEAXWZBz8zEAfjHu1vb2bZTOzo0pnlnR5pNn
	 0NJZBYO4bCgkm8GxyBJ9sTqevCcB+981IkEsn4BryiqLN4RVGRzd2BHUpQpb92ZCMHaS6
	 8qIqSvse8ZwIn76jpGeBUmUPfGqOxlLuGgkGpqHnD/hKZucc9T2pu/skLXQQP6EcRddcA
	 xrvDZBIIIG7uLaYEN/pzFqBMRTPA36R4Ml/aS06OvB9GN+rOErnmP6doHxHnGDqSFIbC5
	 wiBpLUJpvx9vJgfjpolLxAoR7aPZ5oqsMUIKNfvRSypAJlUlv4GFvRZ1xde1utG+4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514942;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fAf3MdidNH/cbSlPBuCLjKRT++BBKGKWvNdwHv2HxaQ=;
	b=JBRUuaeAeHa5LwLgN9NQ1MrmPXzLjSeGI9ztPHqMWwXAgGmq3Pbzr8DMYB8QD392kB2M
	 f97Lbk6gJ6hLnxFzb0/VTQPuy0zHV2Cm1SjLSxORUkDORHHSuFE4i/mNGG5r4tNnJskEX
	 OT7C+9nQb+16yFhJLwRn9Tr6zsCJWsOaisaM1Rv28P/dJz8Y8L+Ok6hmi9So6IqzDgIIO
	 XuuOJrxj2qaBiv8xlFzW7tdLMHpWrgild6JicmMUzzD26euMM7zhjDCykVb4e4OwzjVYi
	 pzQ9GhI9mQODdBEjR7arcMJBhOTVMQrFfnC69a1p9nJaQE8luCcHxAnCeA7m4pG5plQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBE9MwgQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508C2606A32E
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBE9MwgQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38F1D1F01564;
	Thu, 17 Dec 2026 13:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514942;
	bh=fAf3MdidNH/cbSlPBuCLjKRT++BBKGKWvNdwHv2HxaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dBE9MwgQ6T89KPOZD8vmxtq/uUr3v/AN9D77SW3iPI0VM8ClwIbhF17vxB1KrTTLd
	 b4lGdkSm5kF//NuF0CZiVtB+ZBBzm+jgm+pD6iEea6lG2HUlxOoZtq426x2SahV8by
	 1AjEKAcmjr+OVzQSl2AvgyZje4zHSyxdB4oL3BTYF4d5pVweypDelCXKhY7zZBzP0l
	 vUaEoCV0HNHhtd5aDfFQdEQBltaqOV51QzlzMjeQNbp9g1IHZTfBhcXDWWbOs9087J
	 OMFa0B7iqULHIKa1qzthOmBU9vU50nOebl3tbCmSFh+nKkzHV9VmkcOz5LunPWiRGs
	 2ed+Oz6PUUlyw==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:42:01 -0500
Subject: [PATCH v6 5/5] pNFS/flexfiles: tell nfsd which client a LOCALIO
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
Message-Id: <20261217-localio-deleg-v6-5-9369b83d24eb@kernel.org>
References: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
In-Reply-To: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2429; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=jUUB+3A6hpgbvP5sTZiUbhxP97MCZ9wiiQ5nQBd6VFc=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+a3aDZEV2UIrnr3OaNdqyTPngOd6bti8H7Mv
 zTpCuSw7k2JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPmtwAKCRAADmhBGVaC
 FTytEACbGiwjR6/v/JhiDFNmXdcLbV4Q1xnPQSpNz1gdz9iAvwxi/YjYn16wPVdlFQryn2026Jf
 MMBfhy16o9mxjYq4pfDVXQhhCMQ+v+7n0xoTug4nC1Jb7Hfptkv6Wa3EHAUbzM+Zhok/tQ3UOEw
 arOfXYJOplU3svZfQb0ocDUp2Ehnutx19LceL7TXnQel1xMToNxoH09A6DQHHcJanydy5YVYOE0
 YwZvo6dkdOUPO0V3vY/7Sk5vFKdGyIrDUJY9v9lvbBPUsG7oXd4MDQF6GyvEQJwqIi1YCfo1ecI
 NQELVS6aOfmMwYfCAZtVX/yw3+itOfv8P3QHj6zLytAQJx2/ugkvEQIlQNXoDX1LtAqte6iZxt5
 SSLRsDG2nK+xuTDoYaGoi+E5f0BoVnti8CDzXrEFcXRdg9u9qMfJuwG2WUsCmXQXw9wPoqgxor7
 Ja//8fb+kA+ITxlx20mi8lgje2RwZ69DyDN/ywfNCddvoPK75jSCAWIKfUhC8V77Bcpu+sEWoGz
 ZG6kOGlgKMnt1IQG9kflFWfTKzOrJPZWFyfmsdw79FhFbigNKFabySVIchoiS8/St4NpU2h+XAF
 v8sFMCvykYrCE8TxPSxKtv9LqjEvZxfxHEQrTkwCcf7J26mE9NaVJeHynJeskcfvsXBpg7sVD0W
 vPgeYev7gMx7iPg==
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

