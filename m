Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507326;
	b=ovcf19WudDCFESC8jtLR42jKtP5hdiMevpYBfg/v/pw72oUopbIldvJLSWt99VHuusTG
	 t+GUoSScMswlbvno2UpK/04nz0fnmsP4F78Dg3uNp3/l6JeMy7lChnQ7SCBcTiX0VjxNp
	 he0iSDulDEVb6jGmEGDjDPr5Nh7l/vab4vhBGgVlIBiQYdLCOzaiJ+dro99Ke+p6B5m+O
	 ZOLoQMt033aKFwDzZYSG5H1sHwZfmSBN+9vp5GC/MOeTc99pkfmOYwC1WvoJrLDNsgXHs
	 wS1YI/D7DCgpKvISFyxmdB3mm4mNDOGJ9DahccSMQBctK7RloKKl8DhYlUzws3WIMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K5A2sDdIds04OTsfTB4679NbJo5sGuOwsnYnzeKP76c=;
	b=cmtPuv9zOb6WUle8uedWRJ/Js5AoASS72ZxKILGhCorTiFiWZ6J1uIwcfJc3LOh0kluW
	 FicJtD3HR8xyO46rT6M9A99pufUVkgjN+HSdNYCni1/shcSa7UbAxmHi15P3zlXAT+0wq
	 SOIFUJgG78ltnJVhJ6e/wm2T5t/nKqQWZvDK5SS3pUPGHAKLYkigoTY/pS9TuHqgZ/N8P
	 KcTzexSu4XwrF7rdH7NTGICbvUjB0LPTY53wPm9Cpg7stpRyCP5QkADuOs7/4CbVh6wlA
	 yiUTa93N5WJKGlncjeuukkpFdtc2u8Qlb6dHsC0mE+dyqW2FTG3v7DLh+KT6EklqLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90846606A32C
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90846606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C44B5C9332; Thu, 17 Dec 2026 20:35:17 +0900 (JST)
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
Subject: [PATCH 1/3] nfsd: leave the umask to the VFS in NFSv4 creates
Date: Thu, 17 Dec 2026 20:35:15 +0900
Message-ID: <20261217113517.24892-2-zakinko@snowrabbit.org>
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

Since commit 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag"), an NFSv4
mount sets SB_I_NOUMASK instead of SB_POSIXACL, which tells the VFS to
leave the umask to the filesystem. nfsd only looks at IS_POSIXACL(), so
when an NFSv4.2 mount is re-exported it strips the umask before
forwarding the create, and a default ACL on the directory underneath can
no longer override it.

nfsd does not need to strip it at all: vfs_create(), vfs_mkdir(),
vfs_mknod() and dentry_create() go through vfs_prepare_mode(), which
calls mode_strip_umask() with the same current_umask(), and
nfsd_create_setattr() drops ATTR_MODE afterwards. This also lets
S_ISGID be stripped before S_IXGRP goes, the order vfs_prepare_mode()
wants. On tmpfs without POSIX ACLs, a caller outside the directory's
group creating 02775 under umask 010 used to get 2765 and now gets 0765.

With tmpfs exported, mounted over NFSv4.2, re-exported and mounted
again, and "setfacl -d -m u::rwx,g::rwx,o::rwx" on the directory, umask
077 creates files as 0600 and directories as 0700, where 0666 and 0777
are expected. It passes on 84d2b696236c, the parent of 5aa8fd9cea2e, and
fails on 5aa8fd9cea2e. With this patch it passes on nfsd-testing
959f772d0364, and pynfs gives the same results as without it.

Fixes: 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/nfsd/nfs4proc.c | 3 ---
 fs/nfsd/vfs.c      | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 4b433794e6dcb..e396245b8fcce 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -377,9 +377,6 @@ nfsd4_create_file(struct svc_rqst *rqstp, struct svc_fh *fhp,
 			dput(child);
 	}
 
-	if (!IS_POSIXACL(d_inode(parent.dentry)))
-		iap->ia_mode &= ~current_umask();
-
 	/*
 	 * For the EXCLUSIVE modes we do our own uniqueness tests
 	 * so don't want O_EXCL.
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index 37e0eda8becb1..929f3c0ec4a09 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -2007,9 +2007,6 @@ nfsd_create_locked(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		iap->ia_mode = 0;
 	iap->ia_mode = (iap->ia_mode & S_IALLUGO) | type;
 
-	if (!IS_POSIXACL(dirp))
-		iap->ia_mode &= ~current_umask();
-
 	err = 0;
 	switch (type) {
 	case S_IFREG:
-- 
2.54.0 (Apple Git-157)

