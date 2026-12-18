Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590649;
	b=22IrqofXqiWgXQYE7JLQJPNdnO7ZtOZsGABNgC6D6Gxa2AoLKy8RUCn7G4Gy7uzqFvIp
	 Latm1uFiuTcHxvvmBCk0ORJ2S071sdd8aBEykY/Zj+PwXTyPIkGF6cRQjeXgzDjGsPwyu
	 v9owQoL0UTZzRZBzcpa1ZHdzUYO9luTe/MGREIrRuNcZ2Q9AjH6PIolqGW/R00qGVNjth
	 4d0Y9zd/SjjezP158D5WUfyIdxD72kB87QwH8zp7yqXPjuAy00NWclngAyyl83pAtaVcv
	 4L8Nde7ipRQ6+201gg2iajAuLanJCJoy/2Mo+r6AyyuVmR8NafvzVlk4UiYVkDOpQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
	b=LJkmXBN/c1fGDiccwRYsjEZ1f3rE2Gq4rUtgNcLL8+MPRw4UQH4ZrnNpPHmfq7KjGFtx
	 z+kFtG6ACRVAKf6iBqc039mZKoC17tJaBxOw3+/7LApMZGbPzaIA5Q10c9wKU+GVArSIe
	 +MItbfyMBwD6fCFdMxVucjAcaXy0EcM8kyq7pA2yqFob0MET5e3Y/50FtJwci3fLCOY/6
	 WR1dk8xYVy8W7G0PXg2hje3sznj824tXRYumDHYgaGbR+sLig16rcBoxQlTv9/p5lRmU+
	 +VisIuG+afoCZ72Qze0K/klDcJYOql9TrxahRxBiwzKS+HB0nsMLIyuim4NM74ilYmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/bfEJ8S";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBC8606A6B4
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBC8606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/bfEJ8S
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so439133c88.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=e/bfEJ8SMBfmgYNDGlKbRqyTTyer2gl76CRvUarabd2pqHLIMohntEcSLaGg2MsPss
         ZSCWC28/OAn6lAiD9uocoi02aI5AepxI4MwBcYy/O2FSpT5GI1T0pxSyOpKsiG4x9fyX
         XZQvTZxq9iwC/M4LMh6tHDJghl3H5ScHzk3YOziLag2ykc9guTiVNZjT7pP5QxI48eeT
         CefYsAMaJWduqYMQfJrn7aAaSayXA8yczEKCMXAo4yBc8OvsUDbFlaNgIpNlPg504PKm
         /LHJLj4BPhMnWMtNi8IFV/W4th7UMJhD3wS698mxNpkPQ6dkfLl7cPp6xgSIJCssegdC
         BqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=2DJETIbag3guNqWESkNW/XWuUVaR2Q77WMaDoX/qhVJeCtQSP9HMNEK/27vNm6lh4V
         mrWefmmGU4NXcKtaRH53T9gqfKNMGPUhjueOlgv4w73blFKbcJ4ZheBxDCzyk9ttjc+1
         JOdrqUcXi4LIhvTMxi95uilCTxDqtTC71Fy24LPJ16Ikya1BlhvI3TqxvLtQxk9BbtI9
         s4ZI7qv6biPua0wNTgkRXrKUXuvDEQ/TfPmN+CuFke67HK4udulZifpA1hOoGTo7egJ8
         O7hn0XbZuyXdduxY9yvIkuSfzS3YLtC9DzoNKbhSkx96kbc9ZzEjeZGXBSOimSmeNFhZ
         Syxg==
X-Forwarded-Encrypted: i=1; AL+hErEMLXfyJtUodd3byusTY+tDOWGps8cKy6fEE3+DkkObFa74ad5+TcKpa+qyoiyaxsbrspXfrr9r9Dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUam/qHrdQTA6Mea4NBvBNLauGnRxmm8lSpRPxzfXx5fYZfkxI
	8EidnDBnI0PAII+pfCTXqmdslQ5bTMVXNDC9Oid3P7byhfNrj0T+oGYp
X-Gm-Gg: AZFdTZce/4YOKI78aWsuy5xZzoLbcPUnG1kaHLHSCzK3kY2b9MiduRhg5z9NoExkM69
	d8BaCaEXAj7Sm6zlFy479PtVL3kEBLBVev3hfwnku9vTfJ6t1Z5qSRdfVRxqtXXDN0MrCzznqtE
	Kyn+x3yllE+zXwd6i58QU6CdblEEqLB9BrIKLzWh/BE7elYpe9qrim7CYarSn+UGGi7zmBy26lQ
	WxH3t6o9eY4zZH41qJfbYYE5L9WLVloCidO2Ex6Il8GGS4nEV1nDK1RUjrA7kJR1mAP6/lDmEXM
	4KsANtJvLFFCcM6Vz2tQidzjb78NgaoOK2amnx1NeXBYBlOOYCPX1cy7T1jsoujusubycyXukEy
	59ysQxEEZFgPodK2BUiDaAYEDK3N0bvTx/lySxC4jQPiAhC91072XdcJGUoB/SsTGMl7h8Oqon4
	QY/MYv+3Ye+3z7/ko9Ne4TlMo3eJt1GLzodPua1NzYjRgi0U3HW8O81ioL/ojj854RXmnP8/pTg
	5LmP1/Xu222Kg9aLpDKGxJFt+CGlLpoxqO5e8wFHt+kQoaaB7+x2ADL9jGBpWQ0ujpUYMOUhSp4
	Vh8gjqSmD5E646TTl0EtNaZFXB2221zS0qJ5MUZMoYZhTmpwiwZISK7y+2oCa2n0RiU8V5o6GSC
	9eDIafpQZ1J2Ax2HUHeQIpEjKEl9YK11jRtv1HQWjnTDJ9u0GJaf05KwpNO8=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr2199650eec.14.1797590648457;
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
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
Subject: [PATCH v7 04/10] filelock: reject changes to delegations pending unlock
Date: Fri, 18 Dec 2026 10:43:49 +0000
Message-ID: <20261218104355.47010-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index c812316fe207..18242eea32e4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

