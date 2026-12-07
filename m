Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687547;
	b=GS7jiq16fItbUHA54hz7q3VJACt/B2jG+0r5sxq4YkQZgszAUkZxd62gcSPDg6czA+RX
	 QT/Dke0MgdM7jzBkK0X9rcWB5P3ke/oN/Z20AiEyd0dBSyiTBjNy9TLqODtvPcCBack2r
	 LGVX2xEBuDoJPlw8FeVz0gvzoWUAQWKWzjrdR53UZ/54U4HalyAAJTFvQY9hskQWYiUXR
	 FI0Et1bf0CV9w14bMfEs/NOZ7Ko+gHz/yKn15q5vsVeVT35rWAzfbslTnBcaz77wC9J+G
	 s3k6G066hKJ9KPKD4US/b7d3tHi0dSIV5Oh532ZGrBclBgfaKGiPaZQG7QBY7RLK+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=HzObkP+IEQR7QFVex5dHseokFY0RgcGtg4kyd85P+XVfh6adS0AYASA/OKqid30kPclM
	 bmOsQfcClx69ka0B4jnrBnQDi+fZuSNM5+H1IYS6VJZF5PmcrEHGm9wwUmfuTKqRLPXco
	 AVLrB91u5ehIN2JyjLhvvl1lfMiLKrR2FBmGpQ4uU+cZStBkeZk28tou1+k2I/GR5GO3B
	 2szr+pbsPZvqQFm/aQB128QXendmLDrKzWmqpjWlU6nGX6104KEyMq1T7+McrOj/m/Lf2
	 FIJy/pVT9lMj6DSe3PQu2Ng/qhpj2dhkRLRrzNQSrZsQ+9Uvr7dMktLRzjIK0Pw/i1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E92D60A260D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E92D60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso216557f8f.1
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mTWrggDisZSw5cbOz1wsaXIQSq2h67tmEN8ND43V6KnMHd6jTROpe/5X1kpmtpXjUn
         gxXFZB9QUdYQr52R07ZVPPEvVbi6yqfkdGT9cStAS+IAVnYPEGGGe+QpeX3Xc3hCL+DL
         OjBrrD1mHQua0/VW3dd7pukdDv9Cu8PZxYwS9+inxCGxe2e+Qwvfl3+ITxYIrGHyhHuz
         TALJaYMR9NI5k4nSydNx1hPH97cV7aGYdbr4MksodNzzdvsGXBRzdOmugtX8sr6QhQYD
         he1DGVwnINmgyn+N7vwvMOJ0y0w6ybhFwYONmdjGJVxIGe3zDa6/UzT2RejhMuvogcAC
         sBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=lYSd81VdDZwCHDx109lWG8wpB/dOOcb0n8VQk9v3U2D8w+/py6K6OoP1RRC4Gqwt1b
         u2U1CNuJ+ypH0eDSncK7by2YmOm2T6Ij/4C9e9JvF/a/uN+GeG/Q5tDIJCtyy+QskCIt
         Yi0xEt6/dsYCWzdnYPXstfhHtuu2QptQPgz8XwFjcB1/CP48Fo6jQZ4UZELi6P7Ld7JF
         oR4on33w1VufRRz8zZKYKBp6Y6Kv1XGAxsisULPY5Q0ZXiptdVoZHVTNSFbhBbVN9E5j
         MfRklxAorgxEUj8g0kpaEQ88i4fozhSY++8ABkwnCFD55xRs2oeN+KWFoz5Mt1KsxGho
         BMpw==
X-Forwarded-Encrypted: i=1; AL+hErHJgSS2sJtHbwh3OFo/POd3dzSyvTM04+H4EyYI17g8IExFTTNy99NcXmaV3Pciz1Yto+53+Xnk9Ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeF1ybgrJV85AO93Nft5PvF/trNkJiIUJMxYqDFoXmi5EyejGF
	TwAxlWYDd/Txx9X3vzilmhe/U3qO8T/dLgWW2wmEj+FSwDVvzwnmo4/A
X-Gm-Gg: AZFdTZdIBYblHRny3VKPyAp3XEChjWNQalrnoGE8ncoriFXXVes5vXiP0G7wN65R/LH
	Ks8ECwsasrTAhi8QFhXnf5G11nWFodtqSbZLkgOlqnYAHsuWUkJQAiaPPMTVWpQd3+GljIKvV09
	+EKzH9ZeFs/vQAwn44L85++fOMhigAi3OXC02tc2E2duqqLextqjXeM3o9hroSKUyWRDzN85Qvv
	SFXIHv2qZO30RYUz7t2+GpyhK2W6NqGZcPuLryldbrouI2xHNNLFhpAEV7DIkPs9GGLjMibYQ8G
	rlCbrQotykMAxQvQFGxQHhTtWOP18fcE1zJbDxPSlNAcKjNCmDGDOhvyX0cnkeEA6+zdSDb5apR
	ebkgo6tCMf4e809SaNTdUoL2s40wYsfjdy060q7WtutDn7k9zvHpKluJEDWQSjmF8mzWkcv/da/
	AQehw7yr50MbX1bshVn6me42yi6e9NRw3pQgckK5qTemnzBf2nsvaJux6hBcP5JVi6ly0ie/Jds
	7RwL3w2UmRqW4SGwRX8mguvUkY9MuSBBN/XfSEs/kbtrSJsid+VoVXYRf7qx4UEntSc8snWsLNe
	Z4fNphsqusPiR9HU7El2nfIe
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

