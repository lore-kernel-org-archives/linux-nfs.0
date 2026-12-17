Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507326;
	b=msg+iiEKa22+OHE1I21fyZt+z686Qgsy0DuF4d+qvhQwo3V2XwW2wNp8EzYP0Xop3Fbb
	 dIjl2o29glcCYihAbitSnszOKviXNtXnCLvrK890kGMpWiHvPqDjUs6oJB0VW7Ik0TLh5
	 AGtP90S2r64ilWl5ZTgVmpIZ1jVXVbQgHK1ZfMZiTbApxUjtNOC9sZUBnbfPJNQPGpu9H
	 P7wcG1bYisXLyXEris7rxSYm4+uPe7CJxbNQhJSjUuwg21r6MQVWfai9gBsrEbKKk+7Nt
	 mVr8cFbjioX5cSRifVf2XtYbEmwRjaiCxVY8/WHrwxrP/U8/uEk7ozrNyWzxhag6ibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=at2YQaf+OpG5Be/FDFqHwlPsMOP4lwqEStgNMnY7vns=;
	b=Sf7g9BHDwbdAg1KbCkpWCgiD5+h/wXyNpYhEGH5mbodNRHWT+DbqVGm7tiong/6l0VSi
	 f1QB6Xmx03byVkgZPsMC8HzSPGMpLIoWkIyJBEXn607Yp/kuQHVK1OGoXzBWGlwcJxZzy
	 tumCzJBTlBzGUTgaqme+QaE97TtCdMjCONJY7FAv9EUj+skuKa1x90wfX0OKDdman389z
	 4vNOPle+4B2JWMYoP+MsyjEMB+UcktwuaWCIngPDhY2zR8U4lke0slBTiKmmMRbxsVSeB
	 z50Zv5dbf4JAV9mLvG0Nfuh6r9PopXar9YkCN9IBcVBPVscebKZmkrd0GkciOa+GHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 913F3606A32D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D162CC9335; Thu, 17 Dec 2026 20:35:17 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: linux-nfs@vger.kernel.org
Cc: zakinko@snowrabbit.org,
	cel@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	brauner@kernel.org,
	agruenba@redhat.com,
	bfields@fieldses.org
Subject: [PATCH 2/3] nfsd: drop the umask check from NFSv3 CREATE
Date: Thu, 17 Dec 2026 20:35:16 +0900
Message-ID: <20261217113517.24892-3-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217113517.24892-1-zakinko@snowrabbit.org>
References: <20261217113517.24892-1-zakinko@snowrabbit.org>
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

The umask of an nfsd thread is 0 except during NFSv4 OPEN and CREATE, so
this check has nothing to strip.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/nfsd/nfs3proc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/fs/nfsd/nfs3proc.c b/fs/nfsd/nfs3proc.c
index 5c00e3c38a439..722c1fb17c7ea 100644
--- a/fs/nfsd/nfs3proc.c
+++ b/fs/nfsd/nfs3proc.c
@@ -901,7 +901,6 @@ nfsd3_create_file(struct svc_rqst *rqstp, struct svc_fh *dirfhp,
 	struct dentry *parent, *child, *mnt_child;
 	struct svc_export *exp;
 	__u32 v_mtime, v_atime;
-	struct inode *inode;
 	struct nfsd_attrs nattrs = {
 		.na_iattr	= iattrs,
 	};
@@ -935,7 +934,6 @@ nfsd3_create_file(struct svc_rqst *rqstp, struct svc_fh *dirfhp,
 		return status;
 
 	parent = dirfhp->fh_dentry;
-	inode = d_inode(parent);
 
 	host_err = fh_want_write(dirfhp);
 	if (host_err)
@@ -1019,9 +1017,6 @@ nfsd3_create_file(struct svc_rqst *rqstp, struct svc_fh *dirfhp,
 		goto out;
 	}
 
-	if (!IS_POSIXACL(inode))
-		iattrs->ia_mode &= ~current_umask();
-
 	status = fh_fill_pre_attrs(dirfhp);
 	if (status != nfs_ok)
 		goto out;
-- 
2.54.0 (Apple Git-157)

