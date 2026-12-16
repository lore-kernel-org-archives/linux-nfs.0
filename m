Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=4/7C7IH/jpfgOHInNywJf5ElsCnzgic11djKMIb7K4AxjaRhvemOEf3glRH65WASXVmX
	 6kdpgXQmkPRd+Mmpfsda8wZvqlHCocKwBaeaLcLEz6u2E7k7VauIxdo5wGa0hVHvN5b+R
	 fHZHAt5PFos20gbh0cEaS1LAGNfdHQH1YG8g+cDg7rwl+HnyUqBRIKNyOqJ1zXegORNcc
	 Z9zMvWQQt3/1J68r84STWF7lcUtHM1j2J8PPDgB2K2w8rfdjBuAjnGMNfXLdWtAxYFL/G
	 MInlrNnG0iCYMBzzQgFAVNTaGbc2/UO2RTfgSvdRyymDJlIFgqaTs5qb7ZhASeSlIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
	b=gdmDhJtpRiKj6K56jk1dYDTqkd+WqBTHh6KUkQu45aNwvt7rwnGwwIgyjfFHpWvGrtYy
	 7LWjRzId4PK+SeThF5rNfbpQTWsyqXobwnl11/UfQdTJWc3EBR3VSrrqb95Rrrz4jMHvW
	 +yIEkp68fZvosx/E6xahzsTQV/PqtCKDYwmI4xt/PsMyMXGKz7bkA1CRFtS1Su1jco/SB
	 vQok0nb8rqE8Kpi/cmhD5D+TYmGBktCjfTCA0CXhG3GXGGN5hTgfad9S4/aWCgIuaODjE
	 Ld+gn2+DCZ2elfexzs7anxFA9i4coxYB5VvOhn+AQMUNNdNTeHE+IhKb3T1lavmiPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB9E60A2603
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB9E60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso333037eec.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433666; x=1798038466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=fwHwbIClyWBRig6J1yL0LTdQLMF5HWg1vSknC3wr6XsPQEDqUJ12tPUIcqibcj/Lo9
         Bup8g31khWWELalTY2Lght/iPj0F3jqlMLSxWgYY2owe/og/oQBrcAEOXZ+xbaoYK7R8
         0SDgxxR1KK9SYCzu+4glJopX8QNjFUlFkX+OAPbrexSozsx5ozM7P0+LQdxTLmgqEnxs
         tCAc0H79qt97bntktqphuu/0A+tpQkcbGwaxOgdQ6c+ZQnW7HU/ab5MBZHCIJYbmOOsb
         SnpM6L569TvU1VS+ld7hWnT06CTscX8JDKOCl7bjmdUKNLUwOGBYjQWuTW/57fNLCF2F
         rjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433666; x=1798038466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=YUydL2ViYRUu4TAIxEXKIuVMWpCYyOQvOysjWpe0j/fDguDSuwRkw5lHG6hAFv0DWj
         YFf6b8/b/XymYJukbOdCUl2hKyqEH9VaflUyEJepsP2kW/BQGvEGLsyqKslO29g8hxOm
         a/idtooKIhSTzah9354XdbJmkWvh8xrEqE+kmK1U94IpjGl7ngLuSD9dNCOIoWQ+dB9r
         /hbhneSLjsmI8nQadY8uDjlIjr7RJ82KPx2pkTZp3GSvBZzEnHvzm5sLZJ5L0xPBK6L6
         0b/ep1cwO8rNlZo606Sd0tNqG0PLy+IzYNxdwi3Snk76enX2tOvPfQNKG2wBH0VcPVTl
         b/YA==
X-Forwarded-Encrypted: i=1; AL+hErFCrox1VKb3EC7D5r1ofGFHK580qJqCNr98FKuuvhNWMhbNPaA5I2hHrvTYCCO1PXkvkVolW6V/iVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq0iIEUukCo7OSRGfOeNScfHr5JKl0U5LViI8tjRB8dx6ggNkS
	twAj5VBTP64cl27Gj66OPleVmbFlaAwMs8xqp08gDZiEW1v36CgJTVCN
X-Gm-Gg: AZFdTZdr771aiUT7w473zjurHIqGDi+LkMi6oiv9bEGC8j1T/XvivRz2x6nNd+QgNAw
	87VGlgbj8hO+oCY9o/ck56WvC1iQ79xm/GJa1LHK8dH2BhzNv7+BO2GKu8VqHv+qHTvSpFXi4aE
	OG8gtsS2Aiw4ohWBxNdReFzd2S/apLYJpOlWmCvgI0F3nvtzjMK0nEspZ2QzsdwiFAzWP1Eg3uG
	Z4ofGYLEJr9NekV+j7xEGGgkA1ibZYdW8nbadAWWUI00K9FPmlrisP0EGiBoyHyOCYPT6+8SLPw
	Sn5A0MtOa9kwkX0h2RLZRem7au+UaWVPqMwPbqCJewbKM+Z9qHEg6h7GF0yl+uHOTdS+bO205pe
	vYJt51YYpiPPtQLGnarf6qQj129b+BWY7Cc9Vkd16WvSN4yulKa4HsdH4sd6HQaIkJxQpZOcs9Z
	PAieQjbHvv2+NNvKjXaPFaaEZkjbD5B34y5ZZBo1EK6zjPfgJaCTattC6agqUER8bhpYgvzyQPf
	OHGQRq85jIjphFd+Wqd2MBb4HUMZIlav1k3qw/gcfpDOsnQBYj3kVlOhm9TlO6VUvIieLblRob5
	7YdkjJt1IujWKDdP/Q/YIXNdJor9j+F7zRTY0slVtjpwXNKkRNpnnWxdKu7PFNRUH1Z+DdNPR42
	MTKapndYF+RP7+vaGcMZSSxBXZizbNUy1nY8dHXLIDh7Sxh/PjhMLt3Ij8ps=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr4279570eec.11.1797433665966;
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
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
Subject: [PATCH v6 04/10] filelock: reject changes to delegations pending unlock
Date: Wed, 16 Dec 2026 15:07:24 +0000
Message-ID: <20261216150730.96063-5-dennylin0707@gmail.com>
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
index 1ea8a3809004..3f414a72a51f 100644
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

