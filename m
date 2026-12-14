Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289273;
	b=U958qjulcl5ezWqgw4uHNRKzvpKV7Dm8l5UFehA8wqPlawSsJUlc7r2inK4rTiCPTAn7
	 gsTLzgOkZC/2zUSZk5+OIho53bV4b2+R8Hb0w3z2BaV9d/6YPdJ8mty/+uDlVFSKbDf7N
	 d1QYTlJ6jmxSg6ywG0dln0SQyv67yt9hm3XSLqcfw8c5Ehy8Jo3d26uIiNk75SmykuMW+
	 8YdbaCiqOlrjrW9gG6YMLpx8uXFKFm5J+EN4hlq8Eb2BDbr4YG0qjtnia2VC9zmG11P6h
	 A7M3H5i59PoZfzNA5s4gf0yY54GLiBzomAyy00w5acfCS0+JoETzv6ynq5O1TMWd1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=85oC+glvAJGlVtf4YUM2fNs3oPCuqaqG/mEk0J/cwOM=;
	b=AK0THukm9fHwo1fdTrMJYKmFqfBAsmKDMW5BYjCclwHrBZQ8v14STe6B9+mrVszComJR
	 4aJeMNaAD5ysr20ZbLGna3jVZq5J9CJn31odO56UyMVylcU7m9MtZY9VBsSJWhs/xqqNP
	 s0UlxJtdAEI3Q9DFgWUZNGssZd3GXaDvSX24ZAukP+KLFJQ5G6kKvUGJahEfaaUKMXjX2
	 Dvx3v7YugtNQeN6dfdxA6bMEpnVQCQCI6XUmgtR/uta0HA67pgjgT3E+VYPebrwwYfqQ0
	 KSG3DpEKCVOra6ATxLOWQa2YyLecRZm0QDAyviHXxJQP6vzNVks1bKvdQSRkJDrfjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkCjfl+6;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FDE606A33D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 23:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FDE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkCjfl+6
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921e7e4b493so722776d6.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289269; x=1797894069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85oC+glvAJGlVtf4YUM2fNs3oPCuqaqG/mEk0J/cwOM=;
        b=AkCjfl+6LM/Ebls8Qy8WbRlf2aCLgFJgWWDXPllxgvH9UIGZrboNTEzucma/44fvpP
         +HbH9ep0TvbD0T6uWGKXZrKEnZJbP2l3+45a90bKvY1RZKTmky5wgwdejBO9ssn+eQMr
         EU1fbJfTV3aaWaGHs3HJq11NHNAsLrJuS3Fd5K2bXzcafhwUGVcaAEH08/++Met+ePrO
         ALEYzr7Z9K9hQE7P8ZRJdtYqeQnObl2STR9k+03N1OImR7FKqlDRdtklnHepGkLGYiTT
         p9rH3cUUqmyfx7cMq0hJNc8BVH/FxxePN5ZPrDTRDYyHdakQbm4lAFaQamUgWoSo25Ey
         vNaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289269; x=1797894069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=85oC+glvAJGlVtf4YUM2fNs3oPCuqaqG/mEk0J/cwOM=;
        b=ERB/2yFXrhILwayjrs8LjflC8K/MLsIVioZXbBBiHMvefdasjY1QJzoqtN6HFSHv3o
         vYLqEs4K5uelpl3mBzdK97+yYFpfBLbNdcxN55l1tkDnJoH0DXsiLz6Y/+YILH8MUhUN
         T620PFQs+ZCMcnkhrMNVnJd+FcymbRLJfxJtSk4+1Te8wHvil6N3etasiZWTJb4BW+FA
         ZmXX8eXM7w2kfkF7o1KXKwGHjXPzGEwmONIDJV4PVqzWLp3nWfphnBRdEhIKG7hs+3RQ
         TJi8A5x1IgDgTx2D/FkcUEeMs9vJoXDTH+vim7qyP++PKaryuJfv/GvzSXkl4w84IMI3
         Z6eA==
X-Forwarded-Encrypted: i=1; AL+hErFHkcx8GBNK5XFUgHBf/kxkD5ZgNy/WgABHHNd26cNAvSV1x9RJu7P3yfUivrs1YOxHPysmsOOTq0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEnGZkw/Yr6ZE8RmM8E/ydDNbTtPTDfHdwIl8EJt3hptapLGVy
	5dHzEs9qQmfQ1KHRZovsCDgBzFU3ggXFnFh2mKwwMNtRo8RCQmBAibFU
X-Gm-Gg: AZFdTZfJIwa+Yz5km19sXKeuM0dPWDI7PUfxGgm9q3b9xuFkLmZQSHpRvbORljbG0+/
	cedzGpl7A5DUNyh4REwoIJ91bs9n2JvIIx74l/CSLOe1Ex5gMhpY0kqmQzdNt+/j98Itt1q1cZl
	+ijoYhW7nXq2BGcmNnoy0245xEJxpNRIuoW0QGB8kZgQ7YpjK6zcD/rpEt2LRb1X540Cjy0Lo5i
	uQO6XW78mu7jB/LDQknl/zEylA5Vvgs7jDWakWhPBUOSAJVCpNQgO9C/PRxdSP+xFw49OPgM/tW
	Kbvx9IJmdJ4n9/dUkcZTuJXpIqWrNNpO762V1pA67eiigg+Ii1Pl9ttBYxEePiNuZSamDacaIaS
	uk2XcXuCnb6Nlu/XsdWupcV9aA8yb62jv+yU2e4C6mkG9/OPIFGzYn16C4uRGyR43Hwc6H5EtLH
	gQgzuSguvIbTCtyhZAn9M/mPTZHb5vTBVSg4/7f7ZsCwT86FO4PQjBdqZnGcnJyz3rO3KXBRVBA
	H56DzcGAKxTP3dCsYbqE02Iotpj7mHRYNt7XZ6qlpb8BV4RZkvDwH+WxMgNVJanPM+/vd/U8f+2
	+56+0slZ6F7a5qKPGp/JqlbUaCuOAfdy9wjkynz/T5EttbX3MAW7nFMaM9j5G9dN0vH3fDQHFTg
	EbgPACbT6XmO8ZwYkPMe0D/OT2PK2vNonYkewmSwtof2upUESU6Q6DbFMqQ==
X-Received: by 2002:a05:6214:248f:b0:921:257e:dd2d with SMTP id 6a1803df08f44-923fc186a9emr147956866d6.39.1797289268558;
        Mon, 14 Dec 2026 15:01:08 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d0f4dsm2884266d6.8.2026.12.14.15.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:01:08 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 1/2] NFSv4: Fix flag masks in show_nfs4_state_flags()
Date: Mon, 14 Dec 2026 18:00:28 -0500
Message-ID: <20261214230029.17198-2-achillesgaikwad@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230029.17198-1-achillesgaikwad@gmail.com>
References: <20261214230029.17198-1-achillesgaikwad@gmail.com>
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

nfs4_state->flags is a bitmap modified with set_bit() and clear_bit().
The enum in fs/nfs/nfs4_fs.h defines bit numbers 0 through 14, from
LK_STATE_IN_USE to NFS_SRV_SSC_COPY_STATE.

__print_flags() tests each entry as a bitmask. Commit 21f86d2d63f9
("NFS4: Trace lock reclaims") passed the bit numbers directly to
show_nfs4_state_flags(). When flags is non-zero,
trace_print_flags_seq() matches LK_STATE_IN_USE (0) and prints
"IN_USE". The remaining entries test combinations of bits 0 through 3
instead of bits 1 through 14. trace_nfs4_state_lock_reclaim() then
prints wrong names for state_flags.

Wrap each entry of show_nfs4_state_flags() in BIT(), matching
show_nfs4_lock_flags().

Fixes: 21f86d2d63f9 ("NFS4: Trace lock reclaims")
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
 fs/nfs/nfs4trace.h | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index de26df04da09..d9f5e2dff9fe 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -879,21 +879,21 @@ TRACE_DEFINE_ENUM(NFS_SRV_SSC_COPY_STATE);
 
 #define show_nfs4_state_flags(flags) \
 	__print_flags(flags, "|", \
-		{ LK_STATE_IN_USE,		"IN_USE" }, \
-		{ NFS_DELEGATED_STATE,		"DELEGATED" }, \
-		{ NFS_OPEN_STATE,		"OPEN" }, \
-		{ NFS_O_RDONLY_STATE,		"O_RDONLY" }, \
-		{ NFS_O_WRONLY_STATE,		"O_WRONLY" }, \
-		{ NFS_O_RDWR_STATE,		"O_RDWR" }, \
-		{ NFS_STATE_RECLAIM_REBOOT,	"RECLAIM_REBOOT" }, \
-		{ NFS_STATE_RECLAIM_NOGRACE,	"RECLAIM_NOGRACE" }, \
-		{ NFS_STATE_POSIX_LOCKS,	"POSIX_LOCKS" }, \
-		{ NFS_STATE_RECOVERY_FAILED,	"RECOVERY_FAILED" }, \
-		{ NFS_STATE_MAY_NOTIFY_LOCK,	"MAY_NOTIFY_LOCK" }, \
-		{ NFS_STATE_CHANGE_WAIT,	"CHANGE_WAIT" }, \
-		{ NFS_CLNT_DST_SSC_COPY_STATE,	"CLNT_DST_SSC_COPY" }, \
-		{ NFS_CLNT_SRC_SSC_COPY_STATE,	"CLNT_SRC_SSC_COPY" }, \
-		{ NFS_SRV_SSC_COPY_STATE,	"SRV_SSC_COPY" })
+		{ BIT(LK_STATE_IN_USE),			"IN_USE" }, \
+		{ BIT(NFS_DELEGATED_STATE),		"DELEGATED" }, \
+		{ BIT(NFS_OPEN_STATE),			"OPEN" }, \
+		{ BIT(NFS_O_RDONLY_STATE),		"O_RDONLY" }, \
+		{ BIT(NFS_O_WRONLY_STATE),		"O_WRONLY" }, \
+		{ BIT(NFS_O_RDWR_STATE),		"O_RDWR" }, \
+		{ BIT(NFS_STATE_RECLAIM_REBOOT),	"RECLAIM_REBOOT" }, \
+		{ BIT(NFS_STATE_RECLAIM_NOGRACE),	"RECLAIM_NOGRACE" }, \
+		{ BIT(NFS_STATE_POSIX_LOCKS),		"POSIX_LOCKS" }, \
+		{ BIT(NFS_STATE_RECOVERY_FAILED),	"RECOVERY_FAILED" }, \
+		{ BIT(NFS_STATE_MAY_NOTIFY_LOCK),	"MAY_NOTIFY_LOCK" }, \
+		{ BIT(NFS_STATE_CHANGE_WAIT),		"CHANGE_WAIT" }, \
+		{ BIT(NFS_CLNT_DST_SSC_COPY_STATE),	"CLNT_DST_SSC_COPY" }, \
+		{ BIT(NFS_CLNT_SRC_SSC_COPY_STATE),	"CLNT_SRC_SSC_COPY" }, \
+		{ BIT(NFS_SRV_SSC_COPY_STATE),		"SRV_SSC_COPY" })
 
 #define show_nfs4_lock_flags(flags) \
 	__print_flags(flags, "|", \
-- 
2.56.1

