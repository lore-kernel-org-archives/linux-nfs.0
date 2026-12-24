Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088651;
	b=sjJXszwJXvzw2PXMaHuqT9i7brvJFOgs21YVCdqMonsWOzpIvwqxa+WMKD1MLi8Jwsf/
	 Wv3fCwDianfuMFiGOALNDeDIDfqELZo1fhU4XfyJSvsbb6W9OZ6ZKRS5HvpXCSKvKl/qz
	 tJs/xhlcjBIRTVkuUAB5YjGKrV2PkYN/xuQnFGh2SOVwB5qomItY0H5vBENBUwcVKGo9j
	 o/L0jCSa5fSnsFMmK4Epfn+3ZFZh3c3l9NYhj+amvCtgU+vUgm538GFH5JA3dKXXSaaDi
	 vuq/+QeFYMGSnluAwU7pfPsJ3h6Dc0mDYTAP2zmVz1MsA2vp7VWEnX+CPLehGctQF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088651;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jSwwhwAVDtbVkM7u3Lc+zDGhuGuz/H5Mx41eU3RLZHg=;
	b=GoPLS7Ud6vSJSrJPgvEEvRCnyZqLrmW0/xSOITLvE4HjpmiWQYwcoYSluGYm3IQXfmxc
	 YmnyHAZDbEVRxhopZFWUO2IC7alnrB0HD8/yw2tHOO1xq5A0/lYifUhEWhIlJkjTBJlUo
	 WxcgEkkrhKrEwNS5cZeK2PFqlOVA977nztuY2WrxL3JRb30g3B+HbNxIBsMZKH8kipwAU
	 0yXkjkYxMDrcbPBzwErQni5rhTfE4i3llOCJMCGiRAxKAj2sqP+NeoOA0nqLf9l4HMe9J
	 R95U/s78SjRwoYZdSTnlegRKR9lRWsl0ekYeqwdc8mF+suNCKXi3wxWSeuExxP7v5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=EVBVyMG7;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 110B4606A333
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 05:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110B4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=EVBVyMG7
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 647F1C9313; Thu, 24 Dec 2026 14:04:08 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798088648;
	bh=RkbgrDuCmi1ifEvildhiKLSgPMi3tq/oa0Qzijd2HAw=;
	h=From:To:Cc:Subject:Date:From;
	b=EVBVyMG7rSh8H+lO5ZHhEHrjHVfdZrtTYUfs9KdV/s3f5/+fswrQQyvncmf4Z75/i
	 PdP8zqQrDH4+4YLZZrZpFfDQPsQv/2vbJ6gXAGNtZA+nr4BhBck6cwOTfxGIeJb0NY
	 jcSq7aFxOWEgMsOScsXR7ZmVqw3K7eCwgqDQud3XyxPiTv9AAL9AkWc8d1UG+TaU6m
	 LXLdas2geFuPevg2WmnIAWw/9ujblSHG2QHW1nvzEU8pLx8TDcXXiE5Z5ywPGNSIGP
	 VA3VTINfFAuCquynt9edzO+M2vB3/rcmRgKYDkIZvFgmnoEFS5Uih+76C+H3IP0ywl
	 vkkXlr7npxYeQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: cel@kernel.org,
	jlayton@kernel.org
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH] nfsd: read a crossed READDIR entry as its own export's user
Date: Thu, 24 Dec 2026 14:04:08 +0900
Message-ID: <20261224050408.5033-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

When READDIR meets a mount point whose attributes need the mounted
filesystem, nfsd4_encode_entry4_fattr() crosses into the child export, but
the attributes are still read as the user that fh_verify() set for the
directory being listed.  If the two exports squash differently, that is the
wrong one: with no_root_squash on the parent and root_squash on the child,
root's READDIR asks as root, and LOOKUP and GETATTR of the same object as
nobody.

It makes no difference on a disk filesystem, but an NFS mount that is
exported again passes the user on to its server with the request.

Set the user of the child export for the entry, and put the directory's
back for the entries that follow.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I noticed this while working on ACLs for re-exports.  I exported an NFSv3
mount with an NFSv4.1 mount inside it, listed the directory as root over
NFSv4.2, and looked at the uid in the requests that nfsd's own client
sent for the child:

  parent          child                    before  after
  no_root_squash  no_root_squash                0      0
  no_root_squash  root_squash                   0  65534
  root_squash     no_root_squash            65534      0
  root_squash     all_squash,anonuid=7      65534      7

The parent is asked as the same user as before in all four.  KASAN,
lockdep and kmemleak have nothing to say.  I have only read the path
where nfsd_setuser() fails, not run it.

Applies to nfsd-testing at eff2527c79d4.

 fs/nfsd/nfs4xdr.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 86fee59..65a19d2 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -4651,6 +4651,7 @@ nfsd4_encode_entry4_fattr(struct nfsd4_readdir *cd, const char *name,
 			  int namlen)
 {
 	struct svc_export *exp = cd->rd_fhp->fh_export;
+	const struct cred *saved = NULL;
 	struct dentry *dentry;
 	__be32 nfserr;
 	int ignore_crossmnt = 0;
@@ -4686,6 +4687,18 @@ nfsd4_encode_entry4_fattr(struct nfsd4_readdir *cd, const char *name,
 			goto out_put;
 		crossed = true;
 
+		/*
+		 * fh_verify() has set the user that the directory's export
+		 * maps the client to.  Another export can map it to someone
+		 * else.
+		 */
+		if (exp != cd->rd_fhp->fh_export) {
+			saved = get_current_cred();
+			nfserr = nfserrno(nfsd_setuser(&cd->rd_rqstp->rq_cred,
+						       exp));
+			if (nfserr)
+				goto out_put;
+		}
 	}
 out_encode:
 	/*
@@ -4697,6 +4710,8 @@ nfsd4_encode_entry4_fattr(struct nfsd4_readdir *cd, const char *name,
 				     cd->rd_bmval, ignore_crossmnt,
 				     crossed ? NULL : &cd->rd_case_cache);
 out_put:
+	if (saved)
+		put_cred(revert_creds(saved));
 	dput(dentry);
 	exp_put(exp);
 	return nfserr;
-- 
2.54.0 (Apple Git-157)

