Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=Rss+2LZ14OuIlqQyfR5kGWw9qLrnDWrfUT6f+qbFOrvesVc2wGAo6Yw4HO4luUZI1Tvk
	 OrLf87P5N7B3hKIVUgXmb8AONBPeOCWuQ1EFwBp7tY0901Q0SzRkxoQXbRS9aWn5z7yQz
	 QWiJCRsh+u8b6CqI7JF+U9ZFPrynZbZDMqbW0STSd+PbDA4+FdCS7lPMRVAuNO79EZfsU
	 98KXZOfON/nQsHMYK5UqZDECxluMLj8csMtcLHtUojHAJAQ6LqHGEIWuCl8QIQGJCM1Gj
	 bihjWEdZak9VOn4APtdCrjGnRx36ilf1QUaR8oX5QPkMfVpfd/hNfkteVcNvUg+/7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=2o5eiUeF5/uRQOSjzG39Elj0KUl85thqqrHx2qqTDBF8kswQaSAHcjWL03wwLgolBTnF
	 O2klDx+b6OV2GBR2wHO00vg9nQ392+9UP6lyt+0sdSCcE+8vccevSlBhCQm7CdO04oEoA
	 0P87/c9stQX8S3t4833Ba2rV+Kc3lIaNBLDDAjyywGcRD4ak26fgep9YGFnBf5rPwORtl
	 GouhJkQloGbxlraGg3BlFAYLX9S8O2Mr+emuMFZIU6aqMi40/R1upNaq43HT7aBi53VR/
	 He+FVhnACV6Df9cyr2gV1NoJUip5qJhZy6ZPPo0GN6i8zFOhKsD9afYaINfj3Y+8+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C93D60A2637
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C93D60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so2285470f8f.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=p0EpqqtqZsuts7Yu+flmq2sMD3n/Ee4/+DLUvyHc6hFFnLuispxFAapsZ/BgcDzlbG
         PWZFf2BIylWXJTRampURwL57ezSTPSdexp8CTuTUoK+cfmMpWqJI3l48Yt+cIDLwH4Wf
         Or0HuSVqnWdL1WpTks6kLiDi7GfpR6m0E/j+axF6mkcsHJ8tGFzDQ6nUZRKOdtkgv84u
         6g/6F78vZYbMRokiMLQb+llhDXYzi5rzjGb0qv4+1gEtRdEy12r+Oul72XTAriNB3mL/
         jbmFEFy6j6005Nj+ZGw55vsokxPx6rWCU5DU5VywbgiDEYT0C6/xKaRk2s1G9pn66Fa3
         munQ==
X-Forwarded-Encrypted: i=1; AL+hErH3gtz4J91z6H8LYc+BHW/IpgNOz0Sb0kRkgOOd6BHYzthZvkJ46V/lYVyR0IE1teiex0QB1/gzvzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf+Lgo7txAE8aw9vbtRS9KdDxR0bIQTrMHwvCP5eA9agnNzYzq
	k5RbyCS765joVONxlV+WUg2M/ipER9oZO271X4Q3/X1EWSEi+q5QuHuB
X-Gm-Gg: AZFdTZe3pinuZEfKrN5iA63kFDnCXT8drZc02yArtXk16QIJCbN/YgfIaRxZ3NtaIPX
	9aaT2sDE7oxPCGVbXVhwZopwoi1XnlMMZVs30As6fi+IB9DhiUwNOdW5IRaDdoj2mZb0a71bekf
	U8d9mLWLq+DVnWUIQbcrX9JUPzQ3hBFuA9O3fLA/B9kGsNQ27gpM+JeL1Z+H7870zQExROWN0xU
	F1xjNTvIdI9jOP+NvQeaVbM3G8F2rwJCD1M4XLyP1KkpIxwyUb2FL5KSYUKaj2nP8RCjIx14bnj
	FfINV5QAhzw4+0kwlFCgdRs8Ygcxh6kDkCmlKMW856DNg6162JtHlT76pdxy9+Vh+G0+N9R99GE
	AL46qBOxf85nGRzcXMGaaG/l3CP7iJ9EIwC9bbJl9Y6XxBn5bJqMLsG9+OwYnWUfCRLxusTyeQo
	WlHEKjo3gAdDNEE8OrkjFaRmj1JxTgtSjIOp7AsbI2IeC5kceD200F4ap9b1RFdGfBo7WflFxOK
	2iDVVCy0QP4myZ/cBeQRkaxAWgWZaEimGZqKT9ZOMy1OQNlJmqoo3kVohKtB+6szyJJB9avm93b
	Jvps7Tw3Z0f4HaBoGjvmmBF0
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

