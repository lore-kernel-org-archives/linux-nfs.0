Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286730;
	b=HrD9NFFZAEv+O7sPsLr7J4Wk+L9J7IcihV+lcQqGGrXNHBdWSUHOaAysQasOx7XsRQr3
	 SqHSW3r1NBxl4cI0IA6McGo+l6ulxxQk6bNyGG+hE7VZMfKZpP1/3KQ4zdgiulrEHebOY
	 5jBArcTThLEFHWd9AsAqBki6KwW0ZQl0Wf/EVyIuanSv+R2vWFRILY2bP53HDxEAtQAAu
	 X0dpdVxX8qXROcmJ6kAzqNSD1uXUpppQnN6gSeNqPdBCfXE7UnRaXslU76maMYHeC8COf
	 0Rox4Ljj8qtk87gxmnrPv7MMS4TXuDNTrMHk54k6phLITtxqQko60KbMcWRO9HmW/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
	b=Cuzv4N2k8glxm5nDzSwWy9IDmgIRspDBe9k5f3+k40U4JlVXGbS61sZ7Mcu0org7sWO0
	 lF/ycfBXMCF5oFYSKJW3lD6j8pzdXHZKzGjZ9tbKiy2IqvVTKjUOV4BzFU0/6J8GCh4VH
	 naFrhJHCNP+LJjp4edGcvsOp3i6uBbPGVjDgts2KTB6gl60hRvzZPqKS30HpTbgHN9pEJ
	 PV0IhSp69B+i/PqsO/3sTvUsuUS0YAvqzt+I/UbvPY1dxSe8lzvzNaG2/SUqf/8LuXLC3
	 DXMzzViyV+2T2Yg76C30EtjGq+/pOA3bVIGYai99CqDEbS0DgHN5D4/FvU+NEHPuF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAe2zfIJ;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B000606A321
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 22:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B000606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAe2zfIJ
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fc7e8596fso481511cf.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 14:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797286728; x=1797891528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
        b=EAe2zfIJgJuYnOD39iyKyyPabR6luQbp5Yb/ox8KUL+HNeOkHLb5ayzQEmdkL8LKH6
         fMLzsPIA3OuuK9q4xGt7tGYG5pAWQjlOb7w/vnDo79sWH5gK6nJQEaceXiB+AuNKnb6P
         +6i3Ba/PyVSflgFT5crGTeX0vugn2ceeGGfk8JrieNxb40yU43UuIDdHmET8Bvb2zN8g
         MZ0x061iaY4StUN+rDxLORNZkIS6kPsLxST3g90Y83nGPbHAX99PD1niFCAgwsz2WN2T
         L6vGG1+YCljGWR6/BMxLCciWT1hHaKi/vD0sCmD0gFhr04snRZtGjCoh2FzeEbbKiQTk
         XVOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286728; x=1797891528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
        b=kVww0ig0XtmUjpNfpd4XUhh01lWBEcQINNr5YmLy4BDyW6Nr4y2wXTGp/ZLWfg/bst
         Cnlw5P1jGENBL9S+B9cvnHJxqbaoh0euUYJmQ2LkS+Rh2O5P1eQWoX+vLrolUIqrPCig
         avnQ4uHCc76/EBjjAX2zDURe6weqKc+vAEpBpn2xxFsL9DP+y8FOx2dwvwonJhUlVc5x
         1LF6TQ4YREq7aKsX2KHVH3h6FywNEICBPcI7Fx0JqpNnte1B1M9+zYWCSYoILAgeG4GU
         dWPRyuDB8L95YEwlhJmojwBgNDccDY+MJSNNMiIzn6fkk28gYHFowVL7X66dPsBCAo63
         /3yA==
X-Forwarded-Encrypted: i=1; AL+hErGZdtdV8i0WvF9/XZ2jz3gYLMc6rhcP4Ep8PeHirZnG/kuolLhX4DRTxQF2hAymlZaa4kho0C2W8+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FUzYzETSQ/wwuWndL69/cmkzPkPWa6lJ3YKgzE+pyaC/Gag6O
	yMFtziv3MkFrvn08AtUCUe10TzoOeDWf6Giz8gFn7dXSVsuQPdff6ktOeWEPZaooPE0=
X-Gm-Gg: AZFdTZdmKOgCnH26Hog9NFGqVqlg3NgIwZ7B4hu+Y6kQC1oaP/NKss1D2EhSWpgDzvH
	yJecO/CAHY8OmHlg2MnpdEcPq4e3faL7WYNyrrJLSaB1+7H0Essch8ZaQHSvr7SI/lyZAy6F2SI
	IDw/me3bZQnYxZGU2bwsPD6+s6MGOy0slP/7HmxchFIYMwAopTeg+BYGlYzbrhB+ATlqX4+7aJ8
	X5MgyRZcmO+YjD84fb0MxL8GLBoPg9JQRdYMZnLcQ+Cui4Uv5L1HIY/q3X956vjFdZANjFjV97S
	LQ6WMtvJfFE8A2SFac2XCEnKLLqe9l6Wqe3JY4EsWX/NHCEJJ3dJLrRWE1gi1Ywr4MYLi5HV9d9
	Gy9PQYDoNlQTfxf7lPjA83QOWj9D4hJZXYox6IjhMXV8tvtKM7xTeivfLAyHMdxkSk0eBNEFj1O
	bFBPDmrBPuN1qvYxEIO+xVKGrzWEw9xx5stp4IBlmnAKGMib9WvwLUksKxMpV2+kra8PrCagHgg
	1zr/qQrEtX2rtg6X2tW0vR3B6xgkN4DfssmN+kxNbJA0RmSUMUQTDyjdWvy9yNjVRvPAgTqil/P
	grcggG6rRdB9EM+mkvFUf+5CF0tFyIVO5Xagif7ZZ9wh6D1Dgu7Crdb74Ec+8rNc9cAW1XlM0vK
	Pkg==
X-Received: by 2002:a05:622a:190e:b0:55e:2ca9:478f with SMTP id d75a77b69052e-55eab5c48f9mr152674231cf.56.1797286728004;
        Mon, 14 Dec 2026 14:18:48 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:b40c:220d:309:2d4f])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56030f911e3sm467091cf.23.2026.12.14.14.18.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:18:47 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Date: Mon, 14 Dec 2026 17:18:46 -0500
Message-ID: <20261214221846.50419-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

posix_state_to_acl() returns NULL as the default ACL when a
directory's NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips
the default ACL in this case, leaving the old default ACL on the
directory. Return an empty default ACL for directories, and have
nfsd_setattr() remove the default ACL only when get_inode_acl() finds
one.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog
with Claude Sonnet 5.5; I reviewed both of them.

Fixes: c0cbe70742f4 ("NFSD: add posix ACLs to struct nfsd_attrs")
Cc: <stable@vger.kernel.org> # depends on 345c4b7734e8
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Changes since v1: add the stable dependency Cc, use Chuck's comment
text, and remove the default ACL only when one exists.
v1: https://lore.kernel.org/all/20261213063053.29611-1-bugs@stellman-greene.com/

Tested on nfsd-next 6753463c9840 (arm64 QEMU, KASAN): ext4 removes the
old default ACL, and overlayfs with no default ACL succeeds (v1:
Input/output error).
Not tested: CREATE with an ACL, and a zero-length posix_default_acl
SETATTR.

A reproducer is available on request.

 fs/nfsd/nfs4acl.c | 14 +++++++++-----
 fs/nfsd/vfs.c     | 21 +++++++++++++++------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/fs/nfsd/nfs4acl.c b/fs/nfsd/nfs4acl.c
index 94f6ad381ebe..a0cf164109f1 100644
--- a/fs/nfsd/nfs4acl.c
+++ b/fs/nfsd/nfs4acl.c
@@ -503,12 +503,16 @@ posix_state_to_acl(struct posix_acl_state *state, unsigned int flags)
 	int i;
 
 	/*
-	 * ACLs with no ACEs are treated differently in the inheritable
-	 * and effective cases: when there are no inheritable ACEs,
-	 * calls ->set_acl with a NULL ACL structure.
+	 * An empty default ACL tells nfsd_setattr() to remove a
+	 * directory's default ACL. nfsd_setattr() rejects any default
+	 * ACL on a non-directory, so return NULL there.
 	 */
-	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT))
-		return NULL;
+	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT)) {
+		if (!(flags & NFS4_ACL_DIR))
+			return NULL;
+		pacl = posix_acl_alloc(0, GFP_KERNEL);
+		return pacl ? pacl : ERR_PTR(-ENOMEM);
+	}
 
 	/*
 	 * When there are no effective ACEs, the following will end
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index 6905d3285ce1..cbdb6c8ff98e 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -650,17 +650,26 @@ nfsd_setattr(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		attr->na_labelerr = security_inode_setsecctx(dentry,
 			attr->na_seclabel->data, attr->na_seclabel->len);
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && attr->na_dpacl) {
-		if (!S_ISDIR(inode->i_mode))
+		if (!S_ISDIR(inode->i_mode)) {
 			attr->na_dpaclerr = -EINVAL;
-		else if (attr->na_dpacl->a_count > 0)
+		} else if (attr->na_dpacl->a_count > 0) {
 			/* a_count == 0 means delete the ACL. */
 			attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
 						dentry, ACL_TYPE_DEFAULT,
 						attr->na_dpacl);
-		else
-			attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
-						dentry, ACL_TYPE_DEFAULT,
-						NULL);
+		} else {
+			struct posix_acl *acl;
+
+			acl = get_inode_acl(inode, ACL_TYPE_DEFAULT);
+			if (IS_ERR(acl)) {
+				attr->na_dpaclerr = PTR_ERR(acl);
+			} else if (acl) {
+				posix_acl_release(acl);
+				attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
+								  dentry, ACL_TYPE_DEFAULT,
+								  NULL);
+			}
+		}
 	}
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && attr->na_pacl) {
 		/*
-- 
2.53.0

