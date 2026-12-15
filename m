Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322376;
	b=iNl7b5ccawju/SKvvLuU5L3lzhlEAAqslYW+1T1kXvfuFzV1wkb1UElBWBPyHvUywmJU
	 Dx9NdgxngYQl8YSC0357ijIN5XdQ1LHXCkhh4D2fpuPPFPPYyLqk6APouwouxzoEC9Frd
	 eS7M/Wlb9MCy30x3kAmRiwDtNOhuE1ETZmGLEoAKYupLTir//haiIlQzLrY2aGuFF8jLQ
	 tAsAYIFLGroNCjo6vDUmFnF5vw/DuVDX+TZuiu/b5e64fZplvfO1lGsLQsHOJ83gdgv/5
	 Y/G9X6+NhGVLPvHF5i4wKFAPwoIbj8NfnjKxFYbXyKDkoYdmn9kQVz4L20rs6lc9myQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=a9hreePKVVD31V1mwyRSxxk9SQHY60e+tg/0VLdJ+9ukFMkxMOHpwW0MS9UU0KUMm17C
	 9I1mJFzdSs3/WOjZtDhmu0IfyEDsJcvV1e2U2AwMPa6Fsq/o2kpdOt9j1obpyZbq67foc
	 xK7vupg0hnRWnn2DvQEzWDLlIXFoo7jaiweh6Gxdj0fXFuvMZEqy0nr662AJJlajsktHJ
	 U9ks8hJGe9P92yGiQ6YnDgswubVThenOXlsChNaMUMeX3ZNzdV36JCBExCCWYD30UbD6s
	 kP0D9WMMZxZZPBwRzvNJgTuWgXd8PT6Ye+ghJOExShfZcqteZAf/jnpU8mYsMuQ4ykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C664660A3822
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C664660A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so95320eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322375; x=1797927175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sNPImUIc2g/UoUWfdQdst6puw53VYrpL0/XhDQ2OMvOk5E+aj37VQwfECiSo+l2zzs
         kCilgLKXvcEfY0RZawfZMlT7VJB06v8/bvfbrmIrPI0BBSJ63H+vA/31sAneKFsbvfAH
         7jY5KM/YmLgOHj9PrSpWxi2kzSwOiYDFEgcr0oEaNgOE9MLPpCAFllfC8yyG34+0AF+w
         IXAPvOgbmjJV0Dx59WaUM7No2IHvPHAkMKeqS2ghXNI+kRZPiIyY5aDGYXidB4MaextG
         u3nd6bJpTTKqHjQcrZHHNcxQA1j5V3rntdPgsw874hn2g8KVXCQniDqvBYSnxg6VgzgP
         Nn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322375; x=1797927175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=jVMIW8k2kIzBEOKedTHsvq0c5HVbghup63JOFKOtfnI//iyxjiZPP7dFRc/eM47csf
         7pqVYe3C58W1DRG9v1NuZHHBqv23oTgrk80LnCq03x5kp83vmkCI8adKH1cMkW4/3epM
         lxq7/Wr9Jvkt8bqBPs3i5FrkWL7Cf8YdSQugyNFdumj4aYjsdPRFnY/G5SmBB/EGwJDN
         OM/qBc07NWHC6IsKf7VMa5WdIfylH2Ec8j40mNtIbUBGxTIYKq+QufpQS8mkfAdPQ3KW
         /sOi4X5ONtq5c6+3N8mZIWlN1UjY2YUzOFhfoB8XyU0PXSlUMsJWv9XiakSdnwd+ORVi
         d88g==
X-Forwarded-Encrypted: i=1; AL+hErFAmAVB7bljUlqpgOcLKsDxbHlQO3rI9jyevpamM0N52M225RFZ+qoJ5UVu25bFGufcIlncFICcDZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTjfPB0FNvxuYBMb23a9YW1XWvEmX7S9Nh5HHAcN6vqOP0hpf4
	5y/36oao/o+uNhRIUi9YvyVMCW6auHx15DdEif8XWhRbtRj5lUf6aV2j
X-Gm-Gg: AZFdTZeCxiAKh83e/49GAfYjfVXCfUvs4ZlNRmjFxGp2y/ItBRV/SbdqLwqIBvhBnM7
	AsUXBiAw0EwQxwHjLyDcnIFQEUz7bVeq+geng34LuQb++M4ABSMwkveopEJDGkff4F0qG6dVdVU
	SyfxYPT5xhttOx7V+XPCg8UHHPHttMkM3P5mukTgQgJDuzDLhr9B8VAy7bnXT1M2JXtSLmVm5e6
	0Oh+mw49nG531Ym6Ab7r8RJaNLWtbhS7twCE/u4tQrj7imxSDvMXLY5czs47rGQFn5Oldl16cei
	fefN6B1vn6CC06IRDBPqf/09nvd/GWe6WnncY+THCZ/tBmO95sljkUPJQoLyD8Z7LtEtSbfJNlU
	8cBtu4Ms6dEuYrpKf7ef/C5/AloC8bffwH6Gb4X/olh/265Qfc7iw2RJ+TXWY8g54fpLinkHZfD
	9oGViyl9hkOvdPd/4Je51LsXbvv9PaddPReFATRGq4qnY1X88UpvIaqZZzBdAvoiGd8ozOFKdmO
	9xp2tDBm5UdtFreSEVTxATlH/F6XPu+1pr3iDYRreNjUAw72tmOjSJIpIVVMOmSoqUbX1IL8On8
	zjoPCeKOCcjqAzo1C9DFKQxLI3OfuFzfVdmtIHEHrXsBeELHgN+4IjUDn7iScPRZWj5NSgl9z/R
	TOvmBjIaJIxAzxnqbszUeNp29IOtrAZYACJZIJRInZP31usJY/nb2dOAwQK0=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2103262eec.9.1797322374823;
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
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
Subject: [PATCH v5 8/9] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:30 +0000
Message-ID: <20261215081231.96219-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

