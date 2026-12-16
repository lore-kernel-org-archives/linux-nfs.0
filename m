Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=SczhSCVnbamt1kKCvVtKQCEqRburhR4JJdBtaFPy2HysqmUAU6/6uS2dPFVGdX/zKnbB
	 kdxOKmkK2WX6RCw/J0WmJeu9z+jC6iyCor1vUI+h7aTxb4sh0KEB36WpXmOgFB7a3e4th
	 CXdyDOKlVn9Roq0RoRYbJ++AHvZD7RrmayDzhryq2HCKY6RlUBw188zKm62vkjl8sMqDy
	 uph6j05of1HtSyjqUaihu7v/qfk90SEFM1+DwejLCO+FfOZg+aPe/j9XO3Q7w3gkt8IZ8
	 yvNwNXeuAnpA9qZ4h+R7DIWCPTmXykzqfy9XTv5SB+sBvH13dbIabYv1oX6EJX8Uong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=kMw3z1BCk37P2FjGkkuy+ypvqDeQn+uCFNPs9bUoDzHyoLC0Hv37+TqWewTSTckqqB1r
	 vz1VNRHR2D63J0yliJ8MDpfJnPmyf6hM0IZiGRQaEpK1o9eq9ZHOlt/+juDvM5v7jPA6V
	 IRZHtoZsy9ZNnc988xLEFt5lr232XRIf21OYLMN6RRhsKP7/R2V7CN+fpqbRWkK4t1Bg/
	 zgQ1e3Uolg4keqfHIX2NX/j4GXVOkxXvqtt0UVCcAhSeaqH6WmI7rZ6pvBnXKBYcCGAvU
	 hJFBzGpgdGZVem4HT3W6ypo/s/XH0kRcEqDwwWhl7KJt3rsqhbzhvVYq3hTTka+SE8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F205A606A689
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F205A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1744613eec.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433671; x=1798038471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=LP2Ik8RCGbJJoTNp/MXFEuyEeYDfO2e3CJVLfNL2+2LIjZ1JXawut8/9CWX9KDOT/2
         8sEpMlztDgKTjDiwlgSYg3SA3FyW84f3XnJTAEwBr0Mw6QECOg5JBRvYQnIesUoSCllo
         PFOd9K6sWuP/HdDijd7saBAl9jmzHdyyt/UM4x3DY3R5sofWTQaPcMrOuSve/T9qcxPT
         YymWy6hbMn79xeIJ6QhmVSUEgyAOrX6n5/LR5frwKxUNiijACBDrsK896YLfpvWlILIK
         QxY55e4Qn2wCrPMe3vzfD6olYNCF+wBkUatqb1fsJTwAO0yXBcbkNxpnIbNcYiw4AFIG
         kvjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433671; x=1798038471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=jKvXnERfTguZJilmTvDAZgr5g7Do3Sbus9609kZVWuS2tY6UHY5XgiSRELbRN9Osrf
         Om3e0Um6Ox9p9iSRaHYR9Aeej6qUHI4SCnHyyBi4/88hOVIxIxpTImsxb7CfbtAo/2La
         PMIPq1UFwQ48sbPayyJiTru06hSkKYt/MCSX/QxeauZ2f4U00Vs4vPO7welXG4uSq8h0
         NKgfYFPfevUPXnRbiUEKe8GwawsoipCpzfiMNXbaJ5S6tWWAOdOjnSPrmgxPIUhFOqmh
         Zdv9S6x96XdHIDKvEBNBuKnTKAk4ZBXbIg4Bbh7ubpct1vUiommR0NzNi9yAsb1Lo2Fc
         jnWQ==
X-Forwarded-Encrypted: i=1; AL+hErHD50hp7PyFZ3HJiQAzgbJ9HsUg7aQqmQcrRtaaQaYjLcFm03WMMogBlYBB6BxF9JbRaI0Cr3b+7KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIsiu6JAQ38FN3O6CaWyVN9l8hGSGUUlG/9lUeniR/7GW0DYrk
	6Mk/Qkwu7NPp7qhZTcn2kZSVHjiVKgttRy8p0cocbgGfq3n+5fiaYCYc
X-Gm-Gg: AZFdTZdawsiIhwM/WDQ4XasI4FlYLkdL2Za4yU+43U06Ko1ngPRWvRMn6lQSZ30NLpi
	66+ya5jcPBHmtmGOAoTDI/vmuYN9kgDtFoqQpmSptYoPAO6HXixfvH4dh88dq8w+pJDtbVR7WRB
	AN8/OFDw9Cv9twUQn2ObRasbnHvfu7mAX2kTkR3x9cuUJuzqjR7WsKQXAYgJJVjJWmndJc6cwks
	BwUU92GOS5YhKeTNhocpU7HBAB7UvGv3u//VraDOxwCgEB9ZZUVZ7dc6O/obuz3QTDXRmJuKPgs
	6II6dOhuDDm0wBh04SM4cMNHaKX7QKtuKmNu9SPEjHmGy5J8tvVVt0nr0RYWtOKVBvppDJi1P2F
	jUGbMo9tUZkNBkECoI5t0bsfAoSkxgfJvvRhBzBvWHotLubvkNoE0a7XmXr7zbikAfc25Ob53/9
	Rk5dB/MDX4ReQKGsnfKmE9cKYR8qO5Vp2kuWwydePTOILj+JFJX2iWOcLsPvS0uBQRrQAHm7coc
	Ych9b/2TWZxWyDreX/3DU16sRZnuX0341jZmB6i8DggJMXxmfzYb3l9Z/86wo21g7pN7cfgAgtr
	B3effsQooopce4U/XjRTtanz+sDWhLd1r4nnME9ycD6L9N0sMwtFvkYcbaokyGJ6PYZr/lnNzqY
	Y+X8uiwp4L+BoBFtcrMe041Asci+UtA20htkV4vlUXhEXsGwOOg1PmsXqmIU=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr2373563eec.15.1797433671020;
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:50 -0800 (PST)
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
Subject: [PATCH v6 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:28 +0000
Message-ID: <20261216150730.96063-9-dennylin0707@gmail.com>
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

