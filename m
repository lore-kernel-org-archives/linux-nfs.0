Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862287;
	b=4exibgJwBhSYset3/kHY4K4gBzSCWkC6PwcFZocuAEqGguH6GDyQP6GjaDO76fDfLUuj
	 TiSe7vlDBE7P8WIZH4tEzt501JBaMVLrbeamZo4BF0uCIxd6MAbAUuRgcSUzQYX+qjYFX
	 s238K5zLwFDQ0uzrZP0qLcoU36Oy6ip7Gol/DotLzH/PG1xlak/gqRP5o7eTyNzQ5rV8A
	 FqES7sykAdarwE/aFs5U6EjYCVtihhWPBFAYETfJOQZBF96xbftTOPEMpFH9vLjQQVDfx
	 MjDv+IpPDn6nsqDAEvUpBDwun7+iHbFuRVLboNld24Ns2NLcQHOyAl8XSvL8MeMTN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862287;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BhVrYQXMEuJ0hGlSqRgeeMiCAvYIm/DXTDPOveOhDpk=;
	b=WxZV4wBhRwKhz1MRQDyT9m1rcqumSo+xeuL9g0RBxuMRRN9jfXAuTskxNdxfATPdKIUq
	 bzHxGl9IzSEj8OdP1mIq5os8NsL3EUFNZVQOOdHYoTPJFUMB2PPT4ubnTCdWshJ+VrMtx
	 0LfubklCz+V8IWkbFb8ctUOlkb4dWFAse9vywsKKtrsoHmzNplSvDkeKTQKS6XKM31qf3
	 dBDqQtc1GzPfTpDjFlTx720++9nOkABweJ6H1OrDwC+cmXYuYN3w7tQ7IaGfa3wpRMC2v
	 WrcZV25YFOSUBHV324hIwcbw64fXPqjRcj9JoxSoMLU1c2wW7Sj4bI3ozo0aPSqYknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QZ8em2dl;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1026C606A31A;
	Mon, 21 Dec 2026 14:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1026C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QZ8em2dl
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6B369C9336; Mon, 21 Dec 2026 23:11:24 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797862284;
	bh=/wzIA4aF7fE4fMVolOf+VtsOMbZOcwG3ocJI9HN1PRE=;
	h=From:To:Cc:Subject:Date:From;
	b=QZ8em2dlgjyk7Gka2i1j4PlIJCrySyCvmHdoWDNjR5am1STTByCeyPcvgsbrZX9Qx
	 WhM7o9HDPlSO/7eEJ+91AchZFQNhJtqTg4SARLknPHgopErjJqy9uJMl3xJwP9JTmN
	 XENo9hf9aiIYJ8WHzCuF5+eLpxRJs9COTcr/smwI1GWJ3gIgnlI4yzHV2g+zswM7Z7
	 n1kVsqESgjCLm03D2ZWPC4v9HjRKcGsAdei3SUF35KYS93Wi0gjDphPFNFL7O8LjKp
	 pvttpH8IF8RSzUBiYEKrLWFd7TOecsTjTpHzZ7zdjbx3jX3oo9mzG+F1Ch8D9xipNE
	 cl7wKUxLn0dEA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cel@kernel.org,
	jlayton@kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH] NFSv4.2: return EOPNOTSUPP, not ENOTSUPP, from the xattr operations
Date: Mon, 21 Dec 2026 23:11:24 +0900
Message-ID: <20261221141124.4849-1-zakinko@snowrabbit.org>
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

A server that does not support an extended attribute operation on an
object answers NFS4ERR_NOTSUPP, which the client decodes to -ENOTSUPP.
The four xattr procedures hand that straight up, so setfattr and
getfattr on such a file report "Unknown error 524".  When the mount is
re-exported, nfsd gets the same value, warns of a non-standard errno
and returns NFS4ERR_IO to its own client.

f2fs mounted nouser_xattr is one such server filesystem: it has user.*
handlers, so nfsd advertises xattr support, but they refuse with
-EOPNOTSUPP.

Turn -ENOTSUPP into -EOPNOTSUPP in nfs42_proc_getxattr(),
nfs42_proc_setxattr(), nfs42_proc_listxattrs() and
nfs42_proc_removexattr(), as nfs42_proc_llseek() and the other
NFSv4.2 operations already do.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I came across this while following up a sashiko comment on my NFSv4 ACL
RFC, which pointed at -ENOTSUPP reaching nfserrno() on a re-export.

I checked it with knfsd exporting an f2fs mounted nouser_xattr, and a
second knfsd re-exporting an NFSv4.2 mount of it. Before the patch,
setfattr -n user.x on the direct mount gives "Unknown error 524", and
through the re-export it gives EIO with "nfsd: non-standard errno: -524"
from nfsd_getxattr in dmesg. With the patch, both give "Operation not
supported" and nfsd is quiet. W=1/2/3 and sparse add no warnings;
checkpatch --strict warns that ENOTSUPP is not a SUSv4 code on the four
lines that test for it.

 fs/nfs/nfs42proc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/nfs/nfs42proc.c b/fs/nfs/nfs42proc.c
index 09b4a6eca..df08660bc 100644
--- a/fs/nfs/nfs42proc.c
+++ b/fs/nfs/nfs42proc.c
@@ -1638,6 +1638,10 @@ ssize_t nfs42_proc_getxattr(struct inode *inode, const char *name,
 			pages, np * PAGE_SIZE);
 		if (err >= 0)
 			break;
+		if (err == -ENOTSUPP) {
+			err = -EOPNOTSUPP;
+			break;
+		}
 		err = nfs4_handle_exception(NFS_SERVER(inode), err,
 				&exception);
 	} while (exception.retry);
@@ -1660,6 +1664,10 @@ int nfs42_proc_setxattr(struct inode *inode, const char *name,
 		err = _nfs42_proc_setxattr(inode, name, buf, buflen, flags);
 		if (!err)
 			break;
+		if (err == -ENOTSUPP) {
+			err = -EOPNOTSUPP;
+			break;
+		}
 		err = nfs4_handle_exception(NFS_SERVER(inode), err,
 				&exception);
 	} while (exception.retry);
@@ -1678,6 +1686,10 @@ ssize_t nfs42_proc_listxattrs(struct inode *inode, void *buf,
 		    cookiep, eofp);
 		if (err >= 0)
 			break;
+		if (err == -ENOTSUPP) {
+			err = -EOPNOTSUPP;
+			break;
+		}
 		err = nfs4_handle_exception(NFS_SERVER(inode), err,
 				&exception);
 	} while (exception.retry);
@@ -1694,6 +1706,10 @@ int nfs42_proc_removexattr(struct inode *inode, const char *name)
 		err = _nfs42_proc_removexattr(inode, name);
 		if (!err)
 			break;
+		if (err == -ENOTSUPP) {
+			err = -EOPNOTSUPP;
+			break;
+		}
 		err = nfs4_handle_exception(NFS_SERVER(inode), err,
 				&exception);
 	} while (exception.retry);
-- 
2.54.0 (Apple Git-157)

