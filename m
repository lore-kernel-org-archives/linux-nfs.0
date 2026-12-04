Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394449;
	b=lpa+7r9FEKY2P/7gVscGUEM2rY1Klc8dHL5nUAmhvYou0OprA/a6cfqHJl4LvllJOYL6
	 6iSo3T58LwasEUtOOeXGjxA9WcIMbZ9xqCm9bRx30G/aWMHhGUYtgm55sPzCHpWL5esIY
	 J7nbclQZhRo8PWVBJdiFI2MhbuSe1FXokeNCTyfKbcJzhd34gMpcrVybQFAzIT61anL3V
	 he2Ed5tBCKkCPnaNnfW8v6AHGADbQw0FnMzzqvrBFAI0q3hrEgovN7MtvaE6nSGigk+dk
	 YFfy33ue7+/my/2sJQxiLr8X50YAGsPKDHrhsqdqinYPErtcTllaCx4ZKrkZt6dvC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
	b=eIdvkRbw+FDlCRSUOwa8IG3840PVxyKMP1+u8ppCHZeo5bCVk+UqL8PdaSNLABX/x0Hj
	 EDKta9EXlQU7piYT3MPUJm3dxUJYnwbo/gq6pqAKJeR2YFyBnd6tPv7gjCftzkv3PTH72
	 zwDPO9xU2N/4IwZi7kjmRZpiNg57tGA4kYrcH0gzmrTeqlwzIMQNkoz8rWrYoPDs6LDYf
	 NDg3Cm94Fcxz4WAjGB739aXYxasswoN5jGsbF9XoMRALIjyJUSkJGhpAOUeP4ual5zT2E
	 kVWrU37m4xwgdNdPGcFBZKjmGlQGCndn986XvDTWB1S4o8oM6044/qkG0m9Wx2+pyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcHqWhOZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C751606A334
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C751606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcHqWhOZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6936355e9.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 06:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394448; x=1796999248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=PcHqWhOZMGCc7FyeQ71PRl92EIZ4zgqMXRmqBYJ9Ek3co80lJcDVDtrxBH8Rniflf+
         nIVb6UxYGex8fV2AkP33oZElW9WHZw/I0nAgKM5H0yEQ4zXQbIAFAEGs0bp98uzhL8vn
         LyRAY2wAQR6ru5nMZE7TZekA9dPxo/TV9FNjryIPg+sT+pdrPHZLep1g75Ms/+7t/sLd
         jjVt9Vvr+4I0/Cd2B+BRfWoBegkmzpabCx7fTFZzMc3znzI6J5bSN35ixjZPKBWCJpR+
         M0aX9Z1kzXMWsX/gtoAhQLpIqXOQpyHTbTwPbjMgpHLSFJ1ihUWeCgE4PHX7DsjVyd7k
         z9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394448; x=1796999248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=nbPAee/pNzruFfMyt1nLnQQfg0NAM/Oo/zI+9wdiSfs1op3C7TXYU9sa/ZUyRjV9s3
         eWgFLJ17sUCHKsOj9dpQ49Bfnc5Lvh8wMw+WKgWPA5UMLjnymeLB1+qxxuyod6cvLxv6
         xw/XB9HMQcLN2eB2rjy/N7+BMMuvZsaHnFI77CCeAIszy1whKEmQgFHDTRNldkOsDkMK
         kHHXCVQfQQJVFq18E9jBxRqku1UY6BbLTbqR9HPr2Jh7EuLQ5WsJkET7BuHpbPOwwHTd
         7P8P0K+Q8f+ZBWcHcl6EKuha5gZC/6Z6r++/wtPb6NFiiZBaor+0Owl5hNil2Fv7OV3d
         ONhA==
X-Gm-Message-State: APuU4Z8T/s9fSu7jLmHjrRbHAk2Qwa84krzYrIKXIhPCSdWmp/jJZDuj
	dxvKfTeJXT4H/l/JUxO9XoQER9kf6nN3rz2zUugM29VwYCRMcZ4ZE4+c
X-Gm-Gg: AZFdTZcw9sqYkjE1ZEeSAS2v9qsHTV3A6HktYw0+YermVCcOGD2qjLbuvRuVn2/MkBV
	Ld+lYkqNevHxX70Pu2f10E5dUCKleRCvBHYZqwn9o7Lb6JFzpWDXkmDmUarTAyiASdh1YJdCnc9
	2wcAP6+LF0fluTwCWPcX62AMloY6oCXBkE8Olnhmmuz7cs1cgu5iv+9KCgy7lIy8Fhd6z2zT/FH
	GaU2UWX/jbkT1mLPDoFSRU9b98cqtLBehn/Gm0V8N0K4KdXKy5IhV3sy2cFzcdCM3Pt15KZ6+Ij
	7YpNRnQvUNx7xsBodwGxorYM6/wnn8shScLVAbOXUG4dIUbpSONex/g2Ar9WMNjyR3ocH3UN5xf
	3NwM4bLPhXbYpRK+nTXsjjT2y9BGwvHsudtIqLCy36ePxDXUHm4sOA4KjiiehkYZMIGaY5X8yOX
	0aFkU3RDu5sHz3NNHdVmi8qBUnI3Kx9+zE7Uvmq+kyPcAeKvOxkVCRtDigaT27QI9UC/qMdqdpV
	v3MHW7yZOlFAmmOVkYKij+HyY2xLt9YgYnVxZ+Gt5zcGsOxuBcBjtM2Y+tklWuJuz6/9kbD7vq0
	orclVUlo28tO8h1xiNlpxIg8skR8ynqHPE5fXUmKpem9OtYrth5vrpWeuukGVlB0
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr43670755e9.24.1796394447788;
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm45487935e9.4.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 969A1DC0535; Fri, 04 Dec 2026 15:27:26 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 3/4] NLM/NFSD: Fix lock notifications for async-capable filesystems
Date: Fri,  4 Dec 2026 15:20:31 +0100
Message-ID: <20261204142703.1100372-4-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 7e64c5bc497cf17872b38003307f320e8f077880 upstream.

Instead of checking just the exportfs flag, use the new
locks_can_async_lock() helper which allows NLM and NFSD to once again
support lock notifications for all filesystems which use posix_lock_file().

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/865c40da44af67939e8eb560d17a26c9c50f23e0.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/lockd/svclock.c  |  7 +++----
 fs/nfsd/nfs4state.c | 19 ++++---------------
 2 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
index ab5e9ba9015b..73204014d2c7 100644
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -30,7 +30,6 @@
 #include <linux/sunrpc/svc_xprt.h>
 #include <linux/lockd/nlm.h>
 #include <linux/lockd/lockd.h>
-#include <linux/exportfs.h>
 
 #define NLMDBG_FACILITY		NLMDBG_SVCLOCK
 
@@ -481,7 +480,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	    struct nlm_host *host, struct nlm_lock *lock, int wait,
 	    struct nlm_cookie *cookie, int reclaim)
 {
-	struct inode		*inode = nlmsvc_file_inode(file);
+	struct inode		*inode __maybe_unused = nlmsvc_file_inode(file);
 	struct nlm_block	*block = NULL;
 	int			error;
 	int			mode;
@@ -496,7 +495,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 				(long long)lock->fl.fl_end,
 				wait);
 
-	if (!exportfs_lock_op_is_async(inode->i_sb->s_export_op)) {
+	if (!locks_can_async_lock(nlmsvc_file_file(file)->f_op)) {
 		async_block = wait;
 		wait = 0;
 	}
@@ -550,7 +549,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	 * requests on the underlaying ->lock() implementation but
 	 * only one nlm_block to being granted by lm_grant().
 	 */
-	if (exportfs_lock_op_is_async(inode->i_sb->s_export_op) &&
+	if (locks_can_async_lock(nlmsvc_file_file(file)->f_op) &&
 	    !list_empty(&block->b_list)) {
 		spin_unlock(&nlm_blocked_lock);
 		ret = nlm_lck_blocked;
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 061ce98eb414..6487d9706de0 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8369,9 +8369,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	fp = lock_stp->st_stid.sc_file;
 	switch (lock->lk_type) {
 		case NFS4_READW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_READ_LT:
 			spin_lock(&fp->fi_lock);
@@ -8382,9 +8379,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			type = F_RDLCK;
 			break;
 		case NFS4_WRITEW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_WRITE_LT:
 			spin_lock(&fp->fi_lock);
@@ -8404,15 +8398,10 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	/*
-	 * Most filesystems with their own ->lock operations will block
-	 * the nfsd thread waiting to acquire the lock.  That leads to
-	 * deadlocks (we don't want every nfsd thread tied up waiting
-	 * for file locks), so don't attempt blocking lock notifications
-	 * on those filesystems:
-	 */
-	if (!exportfs_lock_op_is_async(sb->s_export_op))
-		flags &= ~FL_SLEEP;
+	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
+		nfsd4_has_session(cstate) &&
+		locks_can_async_lock(nf->nf_file->f_op))
+			flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

