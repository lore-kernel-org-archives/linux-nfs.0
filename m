Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=MJr6tOix3swpeAr0e2FfQ3HVfsd9ysfOaLImGyHiz/AhXc0t3FHjlS/uik6ItcVsKRn+
	 9x/8BeAm2TlB+ltZ5NRAQ7eK7LB4iOpOsN4urc2pHym53nL6Q7I7mJq0FRuzjLNYDnIrb
	 WE6bot2RzgDU/UtI3RCekl5Tia0TrCuNN61VUwHCH8oUKqrWT9oT7Ac0bZ6jrUc2rI5CS
	 hLyfmGPl4Qq/jDyDtpM6mlALftKPJm64LwzyIAkpjGPCTJj0ci0G5yziGLazIckqnFReQ
	 ue+y5vX1/voWlQcM1PhjDfaLKZWmyoqYDtQqvnRRkZY0GhEhR6wUL0G8P0X1FVkvj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=lX3K89udwuYJShgg+B7jbv9Wwyjdr5eSxmaxQX+j7jy0YR5Zy+ED+ruWH15jfNQ0pF3D
	 ZKGwNG53UVUli8KvBgoZNv15XRZ2HFN7RV8cp061BebFdv99BmdYh/8PvTZinDAu71jBr
	 uhts9ZMutmJLahKmA16M8Snec/WxpKEvlzKWE24XwIP0wLp2Vd6jiYylds89EIr4zWPPp
	 ukB1fZ3zFXCu5x3pMx6L80PU1kSTWAkPj+6e8JkS2oVI/v+IMFhWsqsymEdAtunCo53Lm
	 IAhZAYfv/oVyfL1YzggS2xGwwtqclW5q/HaOh1YkV0Idm1rG7h5uvkJJ0l93IKYYtFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F0C60A3814
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F0C60A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so93119f8f.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=WV29UqlP601IW1sIT3LOv/dTMg4+W7E6ChG1DxqE+LE0+4Mqzuv2dn56o7xoOiZrVn
         +V5w1TIx7JmcrGqMnanwbw2CpsFfJKv137sn5WJo8DsY5a/T2ruCF//5z0pojDRQugrY
         yjMNTSf3edoc0MYeDlddJ4HPTlDRK8I32hhvusZh9VqKnjBjDJ9YcF+w8iEPjfLfeR8e
         QVQ244+ar2FweNXaddg2bdheBTtBtMV7q4SII+XD71H4bcy4Pw7SkWsg3ATNdKFirXla
         vNhqLcOBEgb5i943AB5aYI8ZwEW+N47W9E9OANHjAyM/KMurenYm2wyrSMV/3nzY+NB7
         CWAg==
X-Forwarded-Encrypted: i=1; AL+hErGu3rxancYUHRp84FmQL8LDU0zdCMql22VOjVspb6asRgytemtWmA+DY4fRP1eYZfbEzXZOg4wSicg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfE3Ochd92aH9P1xGrAm3uYQXGcIaqPQMY86xZ8sjKrRzBaCr5
	fDP9TqyOJbnm+SitypKQKTcOlWTeGv8EwQE+IhHrCbg3BemZ4XF029hS
X-Gm-Gg: AZFdTZfdkH6z55MEGo2EPRUlGn+qKY/jZstyFdxUmG8EPGWK4dDcWQiHn9DCObXNlO8
	zNRvzbTtgzNmq7SLsi/eHM2Ik6gE8VtCzBDn5wLOh2r+Ge10qDYQRARSAhGVG/Es5h68eEaXHQq
	4R0V6l44lMgQp8HLeZzWUFYjJ+19GmlJY7x3DWQErv1WdUck2zWV70s3GHKu6WT0WvCIXyyguKC
	uW89T2FNLtbMkDCMpj4wkEskfsFaiwsPKVEsR68XLarhxixrS2sl/f+/Ew3BhRQZ1Cf+rIR+dVH
	qURM9DiGWxyz7Y9uxHSevmJvGs4TgETb9nBuCxku9rqmb4u7bla3nit6SREf1NCLrWc8Y+mkhLd
	PWWM2WExnGkxQ9q+2lJvT81gJkzxJdqtAhKqmmBeYOZZpzI/4PLIjXcab69QDFYCg0EiNEoRw4d
	CStuDNd8jX4ULbCAZii6bQewb5iWtumJ9wXCYmmuQVu/s0WUN4RUARK+ESy2vuOT70/FV8sT+Mb
	j76R4JJ7COsLSAa8/dMmKikMByWQzW5t+QQwaebbDIbADj/YgF1Z8kesgHM1D0MMc7RXXCh6sIM
	Wxa9nGDqIHMzF+glPCCGCVpQ
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

