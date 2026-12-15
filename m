Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=VMBXRKhBllrOnBKZsWtHtj9So6Xi9XVB0hG/eUyQmPLedrNKJO+z7Nu/o4LuFHBWS3Vz
	 X4886luur4IfrwuZCOMYGduNZvEr63ojvqyyb+Kz1ONYx8uBX1NhGzQibFMA6TKI6EW12
	 I5Aj95F0mgyVxnI0NwaPDILeYvTQMuicUE2ergXQDvoEKQPMrlFP/Q/c1cXXjVpKhEy8L
	 IMIRayFooiNdOoflhtctJKwYejlC9oIBE6qn6hGYlN+dp+Mz/8Qj4d5+gLqOULQ4djZ9E
	 X7BauLJRM2oVmIY/ksiuEkUu8NKufQUJzCxgFQRHaj4UtoRNvw4/FMKfeHTCg9FFJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
	b=rplK/S2gH3t+aFPdiNkJxvC7aSbqTVSNwjtTXJEA48dRvYpHHLnynwK795NE47pBvPx0
	 AaUZ+5sx3xmmTLOvDZFnQz+QL4D+XIsoM0+L7ahY/J4QBukQ8IOB86deSRMbm4r9ObPz+
	 iXdJNU/S22/WS/JhuhYZTAuWO7kWOg71y29rDDGSmKnlN78nWYEoCz2HA6TWfgiyzw9Id
	 MTZ87z4vabOKqkytOMjE2JawPuq+XjuO2aU1W6qGmmaELVhMx6y1iWIm/QIZe+aJgNbj4
	 gHj4Z6DnTSh9kekl+QqwQWl/D2yRMtwYdVpQq9p7AQbWUBgHbGX1cIXp1zv8U5b44YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBEC60A2601
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBEC60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so102850eec.1
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322370; x=1797927170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=pb635R+f6DFdABWzAguiLzqmZGd/PRCoRCNNBY80hI8buDpqqGSs3YZnE6+a6cm/s1
         tLaV3yAhc0B5PqSREo92UhjNXcjRPxdzdr2tXMdTC3zUHC0QQPCt3c5JQi45kkx9fQpI
         NcoEqEsz6JwTVOjfyj3x2m59agat/TeFamcsUFzGM5eDyGQbEzCmiYbd3TXZPJtp9r+K
         bP2Vvf4yIfNPAYb26LY25lYbz1msu6fWCuxwszd4WjPnUFcM4/R+um8+iKDSV7q+LfRd
         Jmt8Tj6RjiKumkmde1axgnTzfy7i0/W7KHR+tvOCT2lwjfYNXjotYeq3/FoR4cL16Yvy
         oSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322370; x=1797927170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=d4D36lC7vZQWr63/31IUb7gpySzOsicg9DXtaQ4CkWGdwSaDFNXDqPkUP2VEMHXM39
         VkQC9v4pC2yekAQyP4WEobFKpMjpoAv6/jdDaEpS/60VkKVN5mkuoydIYfM/RZyp1FFY
         B2JRN62R6ddKbeVK3hoPICmAOrlIU1kRg+M1npgwXJniNjfQftyDwOXP4ZKqdIQcKIA7
         uh6jT/q79x/EcpxsMl5TN+wICA2/sMTLU6O0Ujque+beAfFxnt0u4uksB7Do/AoSRy5A
         dJakDxGkBSbH4O0QfNAr5oA5P3kaLI/L1lsk6FAFXB5MZXRrKCmLVaRgmv3n7pm1g4xy
         i1cw==
X-Forwarded-Encrypted: i=1; AL+hErFif7i5In/ywEvjRzEV/vk91xL8h1Ry4j5y5kcVPxhNX4br9uVSj6lMD8zekNLTDZwEAoGb469ici4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/nlTCis56ri7vJ3xxDQwyAQmJFCuoc8j7zIPEIKTdGRAMCxaw
	oF2kkYzJ5t0PxO7ADVDiuiH2qKQgZL2DRElGIvAQrGnMbSsDaj2+c1sn
X-Gm-Gg: AZFdTZcr7H3j5GrV1bJ/EoaMzr0cg6YKgEYMbxwI/RPwS23wQjAzjfvACyKRDHn1lgQ
	T+sqlQKmkJM7nRIOJDX4w7+Xqp6q6SWu2X7VgcjYwAtFZ5mK2XMY5+b6NMRZfnxqmwMCwri0M/x
	qXAjLO6pxh6bPM+c45QLRO4CeropW4Jfw9Klwf7clMi3FDZ5MdPAiooc275fZesQ/XgRhrgcTSZ
	riUPC0DMUQswdmmPmi9JDm9iOmzpwE7lMj9kaaD4cxB4kAUj2xzgj1Dr9JXCIIxdKpYd00UQ1LG
	tmcE3GPPgnkNJYKBJVN+q9r7sK0+I5dbWNGs+kcoxZtAG2p/3ZCninibNgxvmyQUWQQnNh1/VGu
	d478RpVnxNXLZ94JOBr5N9RasJEfD4mJQMYJbcTRqDJQ07dmNIQNZd6h55wGidb2RL5aQiJBjOt
	RH/eQOJK3qSeDDgdowLnhWfS4sONZHZzCe+etZ4sHBL2fsgH7hj+2L+zIzvjgz+cLUOgiItz3Gn
	XKtFhZxDCYKZ3DKZn3KSm11r9FbqJ/Qi6PmgiMxSIuuUiyvk0ISjPv9wGq23zHMQOChplUUuxDg
	iT5+nxDPlrwdXzpLIUh00PPK39gAAM6ppfwvCALCf0+PzSg/xyj6yyEcX5Rg8++NI5u1KX1oEyV
	gTBrTEoGOfbMGywhMxAsMPjf7ClEHgcC1QE3sVy0+K9MCtFM9OWLe9oayEK0=
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr11348435eec.5.1797322370124;
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:49 -0800 (PST)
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
Subject: [PATCH v5 4/9] filelock: reject changes to delegations pending unlock
Date: Tue, 15 Dec 2026 08:12:26 +0000
Message-ID: <20261215081231.96219-5-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records the inode before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 640117dad3ca..62d89d133ef7 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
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

