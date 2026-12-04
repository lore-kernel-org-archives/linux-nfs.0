Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411325;
	b=AokDarxXu6Dd0TqKHdEqB/0hJiupHQRu/b+tojPTwW9xR3XCrY6++Lbv3UrXo+NMUpHM
	 HUwYC7VXX3v/a6OeS24ntzP4ZDLZzg79D+bCc+7f9uDe/fECiJfScpd2W0ASxKUYzWDdd
	 Zw+nW9zT3oH/FdqoyHkF9j2O/1Xn8XmFIGGb1pnJbFToOmL+reNJxvHI3G3UPaEhoQIFR
	 nvmv7qFmNelGmjlwq1YfcXaRcnzEaep6XHnj9HaP6yJK9F2N4p9vbTkwR9ug4YntYDhIb
	 TChkHxOBYS8OMOyslsGxsJedtcwJsINXWkXXS8G4xBFXKemXzTa5+Ojb7YlQwHjR9xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411325;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LwTml2gEMCHLoKS4nCd1ii9+lqRxbMzwruCflzq+eKg=;
	b=nN20E4qiI2AuoVBgEG2PDZ6p+CjmWjBvK7hyaBLQanyluwUy75t1MyH82oxu00GFAtmQ
	 o6m+b+bbGMlsKWr5kebU+omR66BXWx7mouIvcLqf93ENsFWYLbVL7B21GmH1/cTiNS8LG
	 shBjSyT144fIMLaWnGsYzswltQoBCOvv1Lsl5cDz9hDy+CCXNas3I2Xdlda1aBok052yO
	 6mHLpf5srnJ5P3U0FpTH/hR563yJaCswvDVLhs3K9H0paUI0K0PqnBpE3JN+oi0f3nIKl
	 D/3zZPwi5Zmmmq7oslkkftn7f3Aj3y3FBZs6Xon77zX7cu6X1P0A7Tlpt2TEDC/59Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXg6d+Om;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E805606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 19:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXg6d+Om
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B421F00A07;
	Fri,  4 Dec 2026 19:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411325;
	bh=LwTml2gEMCHLoKS4nCd1ii9+lqRxbMzwruCflzq+eKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZXg6d+OmL0JtkW3JJ4rTdggVauHZ9qSkEt9Lb6eikQW/uxUYMzOLEkcNG+pUByAF7
	 v85Brka1WKcDUBGpZJQAlaRNKCI1o6mZNlx6tlNDdb8PpUV4eTvvuWyZJb7jC+U/LO
	 Q372XLlLDcEd32jfEGgGA3c/3obleajmZdaU6X1BG1Jpd2XYLAWla5HHPLIf2FXbXF
	 ZGDG3E3rw6RoSuvPbALDL8o1hEENc7sXx/QbLBDF8i0Q52Yq2UbTwehQgxIWMMIvH8
	 xCgVD9aekNCU5WQ05tPYvIebvXCI2KjSvokGwxK+UDkOKcxaQGY4SdIaPdEFUhnF5Y
	 BFjtV8pyWE+Jw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 04 Dec 2026 14:08:27 -0500
Subject: [PATCH 3/3] pNFS/flexfiles: tell nfsd which client a LOCALIO data
 server open is for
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
Message-Id: <20261204-localio-deleg-v1-3-9dcb7d24e425@kernel.org>
References: <20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org>
In-Reply-To: <20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1831; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=YHxNINYxJQ/1gc2ZEpsa1wT848PE7MKXETv69ashhxk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEw+4KmxYtScZdqp4y2yZgzSDkhs4Z4i+vV9OP
 Budqy+kwN6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxMPuAAKCRAADmhBGVaC
 FRvlD/oDAut+VuaNECushzchcHg0t/544puq8Na4O085FeudxyD6v0zCdpiHFr8TBlT5GwD0m9x
 lB0d4WIm/yhRKI72dw9VPFFEkgjRxDjgu2VpablyF7KY3PFEnNrwYOVyZ7WmcMQjD+VZU+34skA
 DMp2w6+7+p71c4Jj5W08ll2yEJMwgF1Nm5ivGUDU8GjtOsugrX0OfahfNU+18lS+cNen4rWsIVJ
 LOtUL+WowXaj00K7CmP+KihXNTm14D5NnfqTZi8Dy1LME1cuDXRBOv2rBYlNSzO9TW6X4pvbjb6
 3s0oqJEhq6M9iLDWgvcv+/FVntJsDbKgcgEASIF8ze2B49EBQTbqO6QNnttSP1Q0IvSd6X7qTsM
 PxDKXshFvMsTnW5cytAWsHRvM0gjltnbPufcrIfXS3KaPK7QMuJmtfu45GchAUBKI6QdZnNXevP
 Lte8/tSQQ3tdTVLbq7kCuVtX1jK9mkTjxOHKk6mmDnaVCHP5oWbAxO/VYn7mojyohv76sMyNCO5
 toyIialidn4qSc04s2Oh4Y7bUMjsnicYmjQZU7L1kDP6CqVLWSgJxhEGlv7nLnntpjP9xgYcz0k
 V/dG4ESOZDVjGxEv1d4NBnpcDkTJAaQD8dCyCpJJWIw6tGr4/ODiEYwlnC4AnjPyGuu7mN2klPz
 ft5V6HR63rWNDsQ==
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

