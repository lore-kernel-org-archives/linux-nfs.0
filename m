Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661406;
	b=SrqBcnrTpo/4dzknNkYlqWWTtf0gQ9Rn4pWVGJEx3YZMbHwutepFZ6j+9Yb3quH3+9SK
	 UViroTzLiUy9SoZofs051MxzipmjQxydZM1nfCMwlQ1cT0XxxBE173BSKiMeuDDyilKkA
	 R13rjG7gidWsvUK3fcaZsBidNgwe22jzAf02pfnwl+l5DqpPSJflFUvrbkFZPuqBGn2Lj
	 tp0vMQgb00gy/zEmezJFp5QnWJ7kdcdObH1qnHLMhqd+tTes9fLbit1bK9M2DWY4GQGUY
	 OsmQO8jOMHXm4Qz5NpUglK2wGhI5JLIaXKVK5/1IQA7I5d8E9YPOvss0CwcU3op98kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661406;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LwTml2gEMCHLoKS4nCd1ii9+lqRxbMzwruCflzq+eKg=;
	b=pWOS+dO/MDQe4zrrnsAyelyMfRWinmrmZY6417yPy5/h+G9tSFS6DLgJFDCZzJGoUg1O
	 W1ezQMi+78XbuAatndwuBWvdz4peCuAg6DMfgEKRmFs+jBqrCqWxIl4lFK3o/42CeZ7fO
	 /9piO2dz3WAjluoC6hEGdIIZOFOZPa5JHM3kiKZZW4GXFk/3ORXuEMRKgC+1ZU3ix9DkH
	 /oQGaCY39Nz7VcFGzetjNe1AD/9wlJYXTEPPGmCSKRCUiu0DgKk6AurvZ2KBYJrYndUh2
	 9c+cyplRIgp7M9uMbDFqJ1DYp+VY2VT9R7L5Mm6sCBvOH0WLeznMcYAr14kcXlUs6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR5KcwzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F028E606A68B
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR5KcwzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D713C1F00A10;
	Mon,  7 Dec 2026 16:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661405;
	bh=LwTml2gEMCHLoKS4nCd1ii9+lqRxbMzwruCflzq+eKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OR5KcwzMZWRWVN4E3dS7apD3D6UOI33Hyd7eONGTN99a//Jzytq2+WsWfrXnAFy1/
	 5sA+6b9KBiI8BN8KFyLtA975Ny8JohKF21lzTerXVsBOyA4vPrhpnxsQh3B+nG3hKG
	 Op4O6mZVr11ar6fSE7XntUvf6PpRyakxW59MuUGDIVPOcdwGG0kzWKB9z3R+ldoeli
	 hIQUVWYAbN8EJM6lLb40SKk24IANwLjRGS2OGaQQdF/8/IwdFM6LsFg5OYwZ1FYo4g
	 NZHXoekkQ03f4JBXZLRenavK1G35qgqxvuwjRgWWIimLKB9IHsFtTnQ8zdbq0hD6RZ
	 EerZv4OHzYwhQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 07 Dec 2026 11:36:28 -0500
Subject: [PATCH v2 3/3] pNFS/flexfiles: tell nfsd which client a LOCALIO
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
Message-Id: <20261207-localio-deleg-v2-3-32ecf3eeeff1@kernel.org>
References: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
In-Reply-To: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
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
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFuCYVsriv4y2JoVQG1cUdi5TJi8fQszZ9yfcJ
 R70UntqQqqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbgmAAKCRAADmhBGVaC
 FVy0D/4yG6A2el+bePd/+ROFrKr/F4ERE4ZtFGEp33LQFiY8AW2IFn/uTYq+QLWUExHlV5ELnQR
 xuYzoVVdvcBKsTYrihmyp+l2gHoC8TdpoFX+z75YkS3foEhU03blEdueHOQdIFuZ/Ut7jGHRzPS
 xvUkkXxWwO3TISuDqjXd6JyXp3M3WS3v3Ex5r3yfkUMXAT5vPpg4W9/mzifowj2INtUqaxCCL5k
 fCUUHuLG7YgsczvYzuwkqSzfuE7xJaLsD/uVAZHn5bNgBwWnoNIGli04KQu71TEI5eJ+NCKzjoe
 YmcQOUh/mcC4JU55L4ZaMlxQNets1cOaCpx0MtzQjPAJbV+p6G+/cMVzvBt69CI0bruT8J1n7cE
 W+dBaUNOworpOZgDqoRaI8TB5G8kcmn0GL9UBgDZyFlvo882QldtaythMN127VjIP6/VZhR3TqS
 +/z518mBnR6PYhfTYo1shvVTe+0ubXgjQsnmud61r2qfYr+PiFkRuPzX2hm1e8H3qn6nUKhgboH
 wGR64FGz5P68z3oeAyChjgxPfejxWJ2CDoK1YM6oGKRQJTpXYAFHRUrClNwG5gr76mEsHOpIBfV
 SF85yOUtpBG/hG2kjkD33XP06qaZUo7O/BuiM5qdn89aFn1xwWedtBdpgdL3IQHVFsg+I+BIZ3+
 tdnWnQ6evu6BMXQ==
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

