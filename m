Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112488;
	b=HLk3tgXwX/O1+TkZ239KU75acuYT6TeKZJnlXjr+KwnIQYTVrg7B+DMds4Ot5Wl7JDEC
	 FtWP1YHyP0XSFFUve2orDbWpoa3B8wd/v8RIVb+4qCf7G5Hk0g43oLXL2EzOaihX7cELY
	 Xmqa9fwtUYbSzmwJQ1h6UiYmPcNo1bCaOeLZUAEhQxjIaDZmsS+obE5ZHVNlRopQ5WaE7
	 YlDJqsxMt2OfCyPNm92A1Unzv2mKDHd4MfW+e4TbGJo1vAk73YjFYWSWJEjCsUZl6CUbK
	 umm6xMIFW9rp6mPoCAMxZVSwWvoaWXKGWAFTQxCRYF7eVLdJJ7PjVMqxXZck0OGb4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
	b=5KGPpybIMDKMd5Tf95Mv3luBlSJCpT+/j/XPobv7tDb75XKKBF2ahwwYzjE5ZF0EAyyV
	 TTva07HgSKLQb1tC7slib03FkoRs/vRQdJ1q7kkBYtHk6zDaD7tPnmwJrBBeIzbhwPeAP
	 yfa03qnSml54gJXGr7oQAw2TYPb0274vRpy+3rhtPDTRTj27L1ybWHfzEU+In+NAOkWM/
	 QRvgsbFgKlO7199NXQnAOHaZ10hyzxNAmWroOT/XnLUv0W79NumxPROSgb9tfD6Zoqj8n
	 QBxHmwcDKQqsTzEKn/D7o3rMJVgaGaHvxodnggRTe7OLr+HKGyno5ol6GnC5wF8e7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaC7MF29;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16887606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 08:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16887606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaC7MF29
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15dd124bbe7so19437495c88.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 00:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112487; x=1796717287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
        b=vaC7MF29n4XMOpKPhLWVeR31Xai3ZdsdxHRfU35/8k4mG7F1yoxndG7gbo31LJy4pG
         LYQZXmr59tHWbgw3M0O9BmuJEYskcswPR6O3xpHwmZTqDOt3mPGwkB5gxelIZ19KaZR8
         Jwx8BBTgyvsfPYEp9C/KlBzv0112QMXhZEbQpNRPDgGiK6XEIWaPJqSMw7GjTYV/gkLd
         s4XXFBbu46xMGMQX0XALbMX080XKZfprWKc351y/zR280qav0DLgdVVEtq1R4OIXd00I
         gFj7QVdCzK+HD9R9qBmm4+5T0Jz1I0zaF3S0gkNsuV5sLB+NUJ2HKliLHeGoXFYMkGgW
         PuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112487; x=1796717287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
        b=D9e5/t1rW4JQTB90GwOAqv9X+GMmOue4jD46TmOHGhwVqj+EnC/pcD9qEdSOhwgfBO
         jmnaSiWkR8+uSLE4kMqOHAMgptsEoMtMe53NDRGwm0W2ygy5MwDwbbWEpML1JBTQl8hS
         VAN3eJcSoQT8uvYigDZBGfyt31D151IE9bv5xkBk0XANNKRurjYqfaDApqCaAb5Dgh2S
         r85oeRfeVgZCr2DmeC592pYwR4nHQBls0aXgjXU82oobQnSuGgNYNNULILEy+gMQUPC3
         eFnltCIgxDBWTEHXqm/dXes+uz5M9OXEjes30JeELkzjpYOhnObzD1NsxXmBnNup33US
         ltYA==
X-Forwarded-Encrypted: i=1; AL+hErF+O2d7V6fK+RHLesGXWDZ4SzRebsbHH9Xj7NGUmRayO0vO/ZsHDLyt11rhCLxyxntO7MSfRoNtv5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8krJx7Upq+OK9tQI8GeJ4z0A/QF0y4GpSUQMsHS6tQQopLtzJD
	KOw9vXfslgrM00jGE28wPxnnuafrFyNF3hTo4+B/AXyXvX7awev0HNdQ
X-Gm-Gg: AZFdTZerUQJzagLbEKQrhOp8EcnvJlQjGzgp6KtB3aeZ6BiQobh4YnQStHUVrOkh4/3
	1h7jYPWcpUXLvNsJTkeBzbQhB3ksu083sIPd4I1ji0D3J2PHeP6yrEb4Ez09oUx31WA8aIcCZ/r
	lXeiUS8TGw2+KBmb2GcZFaVVDXuYh1u1k0Qge+j7SX4tP1diz4S3iZr5vFPC/Q2uaOldK+5ueV/
	2np3VP016N0C6400rWgZolrNe6KtaFhlqoi0Np3VbK3F5dkOZGtAARKF+5A6USQtIb4agGg7l3/
	Og+/luW/xNDc7mwx5hKLxP3wW3nhw0C2ZSF08QjY/xBnFaRMvMeglWa7lsdmkEEUAI76aqNMX0T
	0szcFOKu4B4lMxFL3vWQ5qFfaDnkous4A85KrCsHBf0KYDrh5a8piK9lKRRXwyOaYN0NUR/o2df
	SUtOY6xG76c6MQuSAONjguA7AAZEiqvbOT5T5+uyXybHnP5kK1ATmt/CX0UQrq9ENqB3DtUHjKb
	vCRIhTV7X63IkDQmEvNv7YK+jW/0YUm2uaQaiNZ0uqEKorYmv4gY9/1KQbiZTkZq3dgMDS7ArUK
	RrAhtuJA2AyxoLsBIw3yV5hX2fm7uxtp2fggMQ==
X-Received: by 2002:a05:7301:4606:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-3856f54aecbmr36437775eec.27.1796112487119;
        Tue, 01 Dec 2026 00:08:07 -0800 (PST)
Received: from user.. ([2405:201:c052:b08b:4893:b36e:5630:db93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm39159008eec.4.2026.12.01.00.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:06 -0800 (PST)
From: pavankumaryalagada@gmail.com
To: trondmy@kernel.org
Cc: anna@kernel.org,
	linux-nfs@vger.kernel.org,
	rostedt@goodmis.org,
	julianbraha@gmail.com,
	outreachy@lists.linux.dev,
	Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>,
	Steven Rostedt <rostedt@goomis.org>
Subject: [PATCH v5] nfs: Only define atomic open tracepoints when NFSv4 is enabled
Date: Tue,  1 Dec 2026 13:37:57 +0530
Message-ID: <20261201080757.16552-1-pavankumaryalagada@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

Tracepoint definitions consume kernel memory even when they are not
used. When tracepoints are only used in code compiled under a specific
configuration, their definitions should also be guarded by the same
configuration to avoid wasting memory.

The nfs_atomic_open_enter and nfs_atomic_open_exit tracepoints are
only used in nfs_atomic_open(), which is compiled only when
CONFIG_NFS_V4 is enabled. Guard their definitions with
the same config to avoid unused tracepoints and reduce memory usage
by approximately 8 KiB.

Fixes: 6e0d0be715fe ("NFS: Add event tracing for generic NFS lookups")
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Reviewed-by: Steven Rostedt <rostedt@goomis.org>
---
v5:
- Add Reviewed-by tag from Steven Rostedt.

v4:
- Clarify the commit message as suggested by Steven.

v3:
- Clarify why unused tracepoint definitions waste memory and include
  the measured memory reduction.

v2:
- Explain why the tracepoint definitions should be guarded.

v1: https://lore.kernel.org/outreachy/E78430D8-5F7C-47FD-ADE7-6AA995F88A53@inria.fr/T/#t
---
 fs/nfs/nfstrace.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..0cd73f2d6a0f 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -514,6 +514,7 @@ DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup);
 DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup_revalidate_failed);
 DEFINE_NFS_LOOKUP_EVENT_DONE(nfs_readdir_lookup_revalidate);
 
+#if IS_ENABLED(CONFIG_NFS_V4)
 TRACE_EVENT(nfs_atomic_open_enter,
 		TP_PROTO(
 			const struct inode *dir,
@@ -590,6 +591,7 @@ TRACE_EVENT(nfs_atomic_open_exit,
 			__get_str(name)
 		)
 );
+#endif /* CONFIG_NFS_V4 */
 
 TRACE_EVENT(nfs_create_enter,
 		TP_PROTO(
-- 
2.43.0

