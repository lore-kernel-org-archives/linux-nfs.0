Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540196;
	b=h+WoTsysGWnK+MKusG4walHaYXIi5iZ0r2yh+7ip3zsh6ZWFj/kXFLdbWyuxoDHCe8dg
	 3yeq2z1n6WmsGvXMtQHj6z8dxK0OSOR+JfOqO7xHdiWDMPku8DvJrMxD8p6juMmVU8QMS
	 EDkmjI5SXbTxgUxbp/xhQ8W8PyEJskSxXm8lWq1zrfEnohrmwCi3BdEAGSAkvR3V2f4ik
	 BjmOCk2DpNnteM02nHi7n/nZWnu8gl/l95lP6Bc9qASQo0iDp68I2DyU//LZK1ns9loUu
	 aNxB8wssQ+rqy3VTbJvxw80W5UGlLy2hIF8jJTdFm8Z2F4lBwxY8CgAQzuYTi7EBEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lsCr2GSEh7hMT7E8bKaCsd9dE7/rR/aFOeGAnulI9iE=;
	b=vo07SHmvDdWVR7nbsi4O+q3ifcqDW5XajztfrLrAvcHHLWPR2gizW9gKsLw6nAcPmx/c
	 Rf30aLRflL8aSa5UJEjy6FGGcrsjc610zdPwDLcfP8YnWRMOD6IW+M8vilT613Fr/p1Oo
	 Ia/TWJ0JBAqS1DxAu1iiUQweXNDZmT/Li952/NCxWQ8gMryuHTUKGWBWmV7eR1mE+B8s3
	 gSl1Q7FnlH3x3CnBZJVgo0CdbTpGzMGqNkOUkiTFAkZ1NWmyWEsVYhQBCnLiGvOR7QGWO
	 2vmkRwOrodiZlXQjuJzbEz3p7JT8keTXnjhCizUdwk7+ku17BK6kvKP3zBgudeCKBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLYJRXZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA208606A323;
	Thu, 17 Dec 2026 20:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLYJRXZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50EB01F000DA;
	Thu, 17 Dec 2026 20:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540196;
	bh=lsCr2GSEh7hMT7E8bKaCsd9dE7/rR/aFOeGAnulI9iE=;
	h=From:To:Cc:Subject:Date;
	b=WLYJRXZDS9yDW88wB7ae+6t4Ag7FZ4kxVNG8W8NvqNfWxInTRWQ7wgEZASU9bf1Le
	 MoBKUNF8dvjVGzfgc+fh7Q8TiJ2p9TfYa3TR7kfdysDZOxjGmn6JHcPesqorX9SY26
	 lI+HDHU8baUacKAgDgTjNtSBPdDDpqk/RGl+byydC53DHYjb375YgqRC09whV3tBKs
	 HYzkv4f26VabXqfTN3mz4jmJo8gc7httLWGRccbUqFql3xhNuU65gggkl2YIW2E1Xj
	 1M8xXBvTr/t2AeFn8CTN60llvJBQeG8uJ+ZZMWOXTpSRQ4rYnG3sH7UqnY+gvqIHan
	 BSz29iUxFSrYw==
From: Mike Snitzer <snitzer@kernel.org>
To: stable@vger.kernel.org
Cc: Mike Snitzer <snitzer@kernel.org>,
	linux-nfs@vger.kernel.org,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in nfsd_unlink()
Date: Thu, 17 Dec 2026 15:43:07 -0500
Message-ID: <20261217204309.93718-1-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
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

nfsd_unlink() looks up the entry to be removed, then collects the
parent directory's pre-operation attributes. When fh_fill_pre_attrs()
fails, the error path unlocks the directory but never drops the
reference that the lookup took on the entry.

fh_fill_pre_attrs() fails when getattr on the directory fails, for
instance with -EIO once the underlying filesystem has shut down. Each
REMOVE of an existing name then leaks a reference to that name's
dentry. The leaked reference pins no mount, so the exported
filesystem can still be unmounted, and generic_shutdown_super() then
finds the dentry in use (the last line only with
CONFIG_BUG_ON_DATA_CORRUPTION):

  BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
  VFS: Busy inodes after unmount of dm-1 (xfs)
  kernel BUG at fs/super.c:647!

Drop the reference before taking the error path.

Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
start_removing() and end_removing()") removed this leak as part of a
larger rework that is not suitable for stable kernels.

Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
This is a stable-only fix: there is no upstream commit to backport.
Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
end_removing()") reworked nfsd_unlink() so that its error path ends in
end_removing(), which drops the dentry.  That rework belongs to a VFS
directory-locking series and is not suitable for stable.

The same patch applies as is to 6.6.y, 6.12.y and 6.18.y (checked with
git apply on v6.6.165, v6.12.122 and v6.18.68), and fs/nfsd/vfs.o builds
with W=1 and CONFIG_WERROR on all three.

Reproducer: export an XFS over NFS, look up a file in it from the
client, shut the XFS down ("xfs_io -x -c shutdown"), remove the file
from the client (the REMOVE fails with EIO), then unmount the XFS on
the server.  On a 6.12-based kernel without this patch, the unmount
reported the dentry still in use and hit the BUG above.  With the
patch, REMOVE and RMDIR both left their dentries unreferenced over
NFSv3 and NFSv4.2, and the unmount was clean.

 fs/nfsd/vfs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index 29f80b665267a..0ae9e6925037d 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -1997,8 +1997,10 @@ nfsd_unlink(struct svc_rqst *rqstp, struct svc_fh *fhp, int type,
 	}
 	rinode = d_inode(rdentry);
 	err = fh_fill_pre_attrs(fhp);
-	if (err != nfs_ok)
+	if (err != nfs_ok) {
+		dput(rdentry);
 		goto out_unlock;
+	}
 
 	ihold(rinode);
 	if (!type)
-- 
2.52.0

