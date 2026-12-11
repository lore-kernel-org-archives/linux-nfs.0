Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991536;
	b=bekyrs9o+3Y+IlzsLdxHzMBK3AwRrAEeIVNw8IQIa3G6eyguFdA68fTX1PU6vtZO1b4V
	 7YGkJtUrGBGkSJ+cu1+EDxpMM3Ndn3jyNpP2lP5xmYERdpqa3xPYyVyZZWwu0CkpMvuv7
	 hcCBRqQSCzHMBIiaeGFpyhx7+mfkNjWq800VFZxkFsLjUMn7MPI/Jy+u/SvoOHfapQ+Vs
	 yqBiCUhTg5+w8/r0eim3Ae3LHZ7Kj2MtZaUlE+lGhwGdbH2z9Tf0C4vwKy2VxMnGT8rMc
	 ZW2lJfcE823WS0JuhmQcMTdkg637ljO8xiAroYxwqDc5Css/H3lk0CIVl3qZmFYzHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991536;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mdSYECbTS/qdzaUtsNoKEtXF3qjbSKHW1t+/2abWnJU=;
	b=hUT8PpQjq1mJWL2CeoYzQBwolwnBUHPb+wtt46luh7DhSN2MI/6pYR0Mi44macuFiVQx
	 KlRxi4eafsg5rbKPK37IPW+mZOKAUjtB3WjG+gBq7hlYsMZ1ZjNAbYNPTriTBf3ZAFuFB
	 8T7gvLjXbXaHOUT3tLWTwL7YCyaGUPxO163KvWhcDDRWo8Zc31kuySOAwdXea0JQsJsvm
	 7i2UQTh6C8fEEtob7620FCo/wxOEHrd5G0JI3Z9oJTOV/EWRQKyrmZnX14fcW4r2PVUMS
	 q+1yIYCKGjqKG7Eh3xnGnzdqr9BKIwcZhkEJUM2MsVqDU/ztKmT8V3O+Laz4TFZ9hwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSI2uQ3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BB2606A325
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSI2uQ3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7DC1F00A11;
	Fri, 11 Dec 2026 12:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991536;
	bh=mdSYECbTS/qdzaUtsNoKEtXF3qjbSKHW1t+/2abWnJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LSI2uQ3xn9tuWdFVrGBBg0V8magOwzgicvjC1scI16TthScF6IDttzf0Vzw7hAW1e
	 q/6Vw8KI8B3rznZfmEmPUg2SfKRYvjegZRIs9zSGfsAuxBDh5vwYfeYhlJ9h+/PnOD
	 PWWACgzZ/ky5GlI9Nr7re9xWweAllo2AOkcUWMzsaQt0zog+/pXiTnoVMFN82Zxq03
	 15fdzLC0CdNm1rgwalGMyqxjz1WRgQWhQlW0UxYsi0/L2C+rr8SvkkE9DyX0dQRVzT
	 cehzhP2RZSryt54M7m86HLxedv3pZGhX4LhCGbsUB+3MgrT+2/70xXxlv8C6m7CQau
	 vhUc6TLrt78mA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 07:18:42 -0500
Subject: [PATCH v4 5/5] pNFS/flexfiles: tell nfsd which client a LOCALIO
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
Message-Id: <20261211-localio-deleg-v4-5-6aeec7255516@kernel.org>
References: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
In-Reply-To: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2252; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=0YrjR727SIqWKUFoURsOScYNb2RQX88gU4oSZevvLGk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrG+oq3Oy8LP7GUskGx+LrJw5ta862tu8WhIYma
 I+EgwA2o4WJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxvqKgAKCRAADmhBGVaC
 FeTgEACIg54h1RB9QhO2epXBE9IhP+RLvD6Diqwe8yoYGbiESgfQWrA5ZnX3lokRf+OdJgtAgMd
 WqH8OQL6t3CobHcqK22lwV6hW8XgIqOvr5IFReA9lzGGdL980W4zqrIZD0NilR9lutP0a+INdzN
 RCHcLDpfGcNC9uBDiE7Q7p4e9b36x6qXocvdIxrW+1v6xy4KmW2qv1CDPmtA+pyIW9xgUUNNDZ1
 hEHlX3wKkUUD//YHbt7FxM8NW3e3gbMeSiucZMBeGkVzQ0uWi9p8KSct0HJPYRgISCoitO6A5Ke
 uMSE194t4pFToQKwFJL2+PZVFflw9Aecgzkssbd3HlXklIJ5hyUkyL0qTx251fQRsydEgUc1ceW
 pCgbcCWyGCq1SvkXC1HXXynX2tKKEz1UetaNVN/iDqacAGp0iXas6JuFDrFT3Xa50ajjdKxxTzq
 NP/82IJp8qQLXLTFVBfiN0sbBIuVHxTBwQvr1gomc0VVrM3/WaxXCkpfsNPXQ4F4vL1MHBWPeOK
 GvsptVHt95ppmjQeXZI55pa8DiErT3g0aZe+LpTE3sLdB4RFJTFK0N85iK5+OKnwo9zwPir4wqJ
 g+Ywfpw28g20Hs9mtYdhh01MAy09sTvAU7W/6ZtjEtA7D+Z71AqiQ2f3H9b82ZifqyKHqpKxScC
 bIN7GciSaW6XXEA==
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
this change.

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

