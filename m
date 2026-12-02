Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248491;
	b=d5WHVP68I76J6xkhgqJEFhKr07zKor5lw7OsKf0pudXqFEgcKdhk13s+3Rp1vrZQJ3ev
	 tnbpcbwK5iqK9PykQujJO7bowHAWUI2WzGRBYmXdewx7unswBBo7J34XeNgNuPxq4M2bn
	 QtrLzyMTHCN4IhPYBDuyhAaMfxCWz6wEuxA9jkFWd1HdMWr6pSQ4Ol9BXQMZdqLMPSZVz
	 dwLzNr8gATy80vPAGEG+4nmpXMDvSJuxAfzufb3c4KmCCNk1jTuKWwmMkfknR9CdENI8L
	 rW8AV+e/B58joa0i0m/YgdNSN10Tp9kkCLe/tgoKcyv2AbktG3RQoVWR0VurB+a4hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
	b=RgS3aIvONZgMM22gLGzpbOFOjL1Ta/Tff+lC4BLtx3ZAGXcxo8qG0btcb/jBpbKaRLUx
	 4ezWSTmDwlxvD60phVMBYCGxzPnUXj7obLZQSYwSKx8JgUeoB00pd4S4Pn7BFTjql6aFM
	 l2knV1jmJ2/oKXtNWyHDX50WaLztTmziXNuyM1QnCwUApP2bfqUiEuyf7tfUKDAQzClry
	 ccxo+wmgu6l3xl2LiQVMYJvJE+16bJwZuF7J1kukJhUCJTcHYY/nkdBp1TOBQ6veKhQFP
	 EZkal4FH4yk9Xfs3w0NFPM75VSVp714ZmeYRuToVFF3nkLtKrzwrHhrqVoJiMYg3Fdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307E4606A68C
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307E4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so7894455f8f.3
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248489; x=1796853289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=DJMcsRaC6h08J3rv4Oy93wIc/4P+gNki6EV6J1CFkfF4q+czhBj+vKXViy/IGbLES1
         KwuGz5fW9yef1bC90/5Km4pv5UmXEJp2avG3FpJMwVztuXE88XIkFjXoxGqxJh9KmIp4
         CNXH0fDRDW1JZYUwSh4JOlSnYYAACPbiqyFQgGu0X3cts6VCMFRn7f9UnL1mIARMTJNB
         8xdic+ByMGdHGi6DeN1g3KLW4raktFuQDfLWUTWFN6DWpoDYl42aD+/Gv8QDv+84mY3j
         w0Ymf7QWrH40xkbRXjdFkwRgFbmrdPywnktpu6kU3h5gHlKcfXbHDVLxPSXXRXSlDJ2f
         7Kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248489; x=1796853289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=nKKKx40BWPOVeC3anQLq8DkQxVmoRMjPjxP8tGoyoeVT5guS2+DWZx0MVH0ibSRI3O
         9fvDqBAZ8mNp1nFbj03o0frCsKG339IlaqtDvcZdIq1jUTXRGv6nhY0IFZCB/Q3oxRcb
         2cTaYpnG83T7UDC95RB2nxwPJJdiM+RDyQSIbUFMQ7GQnxpnkFrAaInSywfXduga1QwD
         1UxVuCb8kK5KemVdN++tlLsy1ZlY37tHR5zaElH/XecUJOOGXJtYj5paEAbdWNMenPVS
         m5QRoN6DzlRv8OHItimAkwwStybdPyt9/jMPhNezavck6Zu362IppyeAHsspBafbdBfe
         dHNA==
X-Forwarded-Encrypted: i=1; AL+hErGXypn18ysLYgWzMgtC3OKj5Iy5r9Y99FN+8Goa8VjeryqosxA1OupYVQZlyiCam4Iwy56ooM5be5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R4OvTa5fW0jdOxSzK3XG+9cCPPfEbV7zviTcRlK8P/R3tIiVx
	W2p/6TnIQVsl8u/i631jLchfXw2zbm9y7TxX28piuQ7q2TLXpOnZd0HT
X-Gm-Gg: AZFdTZcmnOAHmx/gGcoMk5tlXS4ZayHTR44I0LnDK3il7DrRKH+D6eBrsiFqDH7hEtY
	BzpUfmMqs49WRPzu5cvl0Y5+qbnA2kc+vFIFKTHXl/YefDCDKKhVC7vTYxj1KFaDQ9uwpqci5fg
	avgQfZHgHVBbhypLTwVmaDwGkjx/zfV28q7EB6IusiqGbgupz4i0OL8RqSuek9NN5ShP0JzebHS
	g+PE3IydTNwzbhtU6p8Og6aPfKuBbac9+VZD30rp+wKrRRk7KgNKgXjpQ1YkXeu1AurBQfQPQv5
	etmWiBeo5txIvAB1hNGeXyDHeG/bLKsLQRROiFDYwvGMJBWB1YvV5oWE0zVRq+JtR5w5W+sG/72
	m73ZXCyzATqmeg0uC3c4mLSH7egxO5CpMYCA8FUeC1ke8cL7Ys90VdZ9A2UYod1LRnv0BLm4Qjw
	e2Io7kYu21Zmb1zdJb2HGHQVNL+nV6CSnjmwnRFn6EzqP95mpuH8eVR37FLzCHpKSV+8n0Tzm9e
	Qg5tIa41Gjxtl0pCBmpPZ2Po/beYpc1kp/Y7UuS/ZmwWpAzzOrQHyC806Tos+2RbwDzh5A47xYb
	3nY3w54q1Qlxnn2x6K/MWg9g
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr60224358f8f.0.1796248488608;
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  2 Dec 2026 22:54:24 +0100
Message-ID: <20261202215427.798262-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading fs/ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           |  8 ++++++++
 include/linux/fileattr.h | 18 +++++++++++++-----
 include/uapi/linux/fs.h  |  2 ++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b3e84226f71..5e8979e2bb44 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 4db19556981a..898511c04f3f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -8,21 +8,29 @@
 #define FILE_ATTR_SIZE_VER1 40
 #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD, COMPR).
+ */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
-/* Read-only inode flags */
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

