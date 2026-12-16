Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=ydRGQXiYrOxwECBE+wSSfj470kVT+Jp2qxdrsJL5TDadlvxB8qB/j55Il0WptIew1D5F
	 E5BEBJWzvDulTu8en5ndU0ZwAQYFaaUPfT1RZ9OXbyLjQDKZS/faIOTk0/xvwu+MsIBO/
	 sfs82TtkYZ2jbvpSLeH5peLsSWSCaNXxmuGCiVjHNVf0bTKgYAXNixL2NrNq9+W9H+y8w
	 kL+qfw5v8iliAJaD7b+HSLK7NUo5oAXME6HcDxEQ/WaRF0g2nY5NKg22d4vSnpZLsskbY
	 RX6S3a0b0JJFKz/RnGJJeEi6/g5Tdboa6B4c0Fq07lh2GaIpX/89qHIarSIi4j8uk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=rI2mQkVsS3NOk2U3zS1PPo9rMRCz573Ss5D/9VWx4BLELGILG54Qkz0uNVOnyQeDyTTd
	 Ba/aXCpywvnZmoUQ3BBkC9MLfA+461oOSFSQM9Bi1/p2r9ep6/LAJIue9e004Jy4BRa0F
	 EfpxsPrbgubMbGUax/9jKg0iP/C2mhOZt7mP+l+tLXloBhickK+mjdMzu5DWO6km+g6sU
	 E5q+nOe4HpyEnV7eXy8LbUHJ8RXXlotuY0i6ZVMrbWwJqRh2/IlGT/7Fkn3KyiW22rLvb
	 1LTZZhR8mVlKdtiPwc3p24uHpajrENpYFo8lZ+f1L73RHx1mXZ/bSML7tr5PtiEijZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F6A60A380D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F6A60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so428898c88.0
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433670; x=1798038470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=FfTTTxCb8wK37GPLfIY/aoPFbBySuho4fuWr5Q35OmnkkYL+BZY1RonrCzjyypB1BG
         R8imAqEGEYPLMr2+qEl907pomfBSTpUV4jW0x+TCDRsRmApCUUm1UnFv4K7ay9SSzneC
         xLiskT+wZkxMoQmEMcjnCVoLsgm71HbqM1rD4XGyFkVwToLxi0ityXDDnwnAdyFODvkq
         BWuWXHEkM87SpXmcYDpb2QxJLNdKe5yvdeUwgP1q4vh4pwHJDB/zXXgfj/EzmwJCiL+b
         IFT6b5oelDEGhb3GR3pSUOSgXKy6NkcEnkfO2zUjivYRGViz53tkmMXupqu5n9Bgrdyp
         ig6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433670; x=1798038470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=w23kAXQxY2Z5dTJXnwlUx3VIqZw0SmpHrxdoCaIxIEpfXXEwNduWi4SljlS1BgBkLP
         RpMARM22t0BRDdE6jo26vCKI86siIwP13hwnBiSgCF+++GINR949x+AHdhTqGWLcspFg
         e7dVTvZRcofTzJZaiKqslkpBOnQy4Je/NVgxAKY0wJHr86AI43sXSwCXlSaGYtMug8rq
         BQAvY8elfT/6a2hEDiir2Kq1bx+g1/O9mV/L2utgjQF2CggaSnPjuU1AtXyOeOxsEEcr
         D16PRsAULy2gd4YqxATFab0LR5ebYB9dAO3MCEt7US5L5xentvnvtxEprjSciEMzawU4
         OlHw==
X-Forwarded-Encrypted: i=1; AL+hErEofegHsufkTAz2DYsEC6/tXwunRITAt5KRX3wUyhMMna+gsiTS0DzuPJ8QjBNiLWHnBwB+Ek7wep4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF06BQic5e43mZLJ9kKSz1PRe/duaKTEAl/Vms9QsiWRjB9Jl3M
	jVjoMrdea2lY2Ka5nlQ9DoWF3lfEeqD2TI5JsB1hhCVzenJhVpg7pZSR
X-Gm-Gg: AZFdTZeRzCDq4ZfI9Ipb6AVG/811tjCAk1V6xc1rQXmiJGHgpj6/3pewApEnZnKQnMw
	rda1GuxgGEQIfFj5yggVc5nEbf+gHsvevLZrInqd5ikmeTx1OAO6Hxp53P5BYLb7SrXSG0+oEyB
	S8YZQ1S1OhSV+DRKtxM9/tCPZz5MVtH9aOMFE+2XjoMMGadjdyFVh9fUVYYvResayxnv1vRLp87
	CXeA7sb8SbxIdjM1hEfKGUxLqX6/JzixsR1AZVa3vAHVLf08opxNm3QUpsnB22x+mw51xc9+to8
	0wPwIhOA1Nn9UGaGn9/FOSIjuy1MuhfGPNlyCP40WZWe+LFFg4Eo3GNsR/IDRZce57vyghKTNcw
	3MuwHGWD7j/gcGPN7UDdsJ/fAj/QMk7vRxstHLUPdItaBWorMOsVEOsqQgK3Q92ncyX2LYFjFxg
	izZ9iIK3Jl4Sgy0nSxpLgjMFgTbJaQFq9s9Xvcs4Z0HxELw8l64mbaoZc6sSgaelWaG49ItXC0Z
	WH0CSDeGPjW3cFjWPUGQ8t1wQtIWYV0/7beThKFIP+QjE7oTg60MMvs0IARIEkk6CzfbDEYuhX9
	jlDOahUYv1seBdkxA5e+idTpPqCoa0qC5SxbLN2Q1oOrRna+Ns0wt+XlpgSRXzL2NsRwVwMFmRA
	adTnmLV3GjmP5140M+ByAF2oG6Q3tAw+2RHpdBYPXqi+KL3vJ5+GarjqW0KtB
X-Received: by 2002:a05:7300:72cd:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a542e7b44mr4916948eec.20.1797433669644;
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:27 +0000
Message-ID: <20261216150730.96063-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

