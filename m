Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655708;
	b=gCRh/m/sKjUJNgLoPGycS3P3eOYX3foJQ6Q/RW/MlQxwbJ9+lNHyY3l5OWLNipDC0ls2
	 FNAuHPDSFNJfujfiMCLDUrAQ7I9bUdLrYX/zfHvuBn3zjTc/F8gI+vWspqbjAktQglQUj
	 Ah96q11ZfmG61Kw31SoNOE3SH69QyTIXARmPS1RsTssx78ROZuTZe5XkS/EM6zZYIDpA+
	 iT/nagF1vK1qMwb9wUGYSN+uxzNGUWDV4j9l1osTciyJJm5gHaJKKyRVHvtNYC65+J/H5
	 l9fuxAawJN61ahxHS5KHmgEAZzEo4/btsiEWei/Zgfj7qryEisOLAeRdyKpM3aCa84w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
	b=ZXKukVCa/kn8nknOOa7rxKxT1ul3T9EDFB6ZxMocloTl4RJKEirHbWAo0JLXosyiSSL4
	 /v2Dfj96xfXr81j4zG8xOUDdoiYUDqyKkVYhfweP/X+u4aPeO0goHuXL7IU4FJT1Csrk+
	 Ci8/M+ZK2NBVbqJfp8dbRIVOQ6JF183p7V1V62v42AGFYqywn9p9SkcxjzINHGqEjW1zs
	 qFR4wlKrjzNBIv2Tbi+bp9u43c1Rg7Xaw1ItSICi2ZONsNGAtLZ5YSY3JQS2vIVryGwZG
	 FshRhLFkAcSU9xlcws3afhbJu0gMYjh87hljZeJKWJK2ryzXRQszbzJMPAqvxx8fkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C0C606A32F
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 04:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C0C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso762490a91.1
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 20:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655708; x=1798260508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=NheduAZm4VanoORMHNqQXAKtp5Fot2lk+IELT2aGmWnIH/X7CjfGofDA9qrHfE/Bk/
         GA3broNH4Ivb/XRp5A7GPHhP2/sBPGkTgbJGUUz4MRwHgE8tk6btqpn/MZZg38WY07ph
         JOQoyi0kCg2M97POJn27O5Y4NVr/DbzIBMH4zGKoEnOkLBLuQjf9QWpVFkQtQi8hSH0C
         yoNX1lKDdx4ruvvxc8i64txIJWG56NrXsxGDBW+PYAvOfmt0NjxOub5op3AVt9SEsa2l
         3v9Q2c+7s+nXp8pQ1IZTbuaXlWu4jvZnyPffNql8FxlH+YkYjb3XH8YbyMYFZLFzRqkS
         x29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655708; x=1798260508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=f58zaJNAnaaV8QkXSg4Dk5f2z0tyv8SxuqoilGVaXRC5GgeKhlyR3+hvIuAHGT1EKa
         lqpLvdgD+gsHqIRC1H09P9JQ1Qc4kRpU6mGN8PTvC8yXKa89ZRrouWos56K95WHw8Tyq
         ZKwiP0uvIV6UM6EGg/fYUrUmEw5F+Rv3g2aghqG2kd+1gv/1V7e/GudOYHaAwIOEN3iP
         yIgPRD4Bxi7qGtkZcOvL1BOWFaZuCCzAgP7F+SX+gL93jg93r3mfsrjO6k25GFj7jaTj
         MAqJUBBwhgB7UjSRbiG9n8Uik/9LNJ4fBV9HDnMA58iY8BodWeiOd6BVYSkgluG/Ohou
         +WZA==
X-Forwarded-Encrypted: i=1; AL+hErFdpprssR17yY0LdG1nom0lZqm1wWa/IIdnSdRmajDd8TgYTdgmUgg81dALpP/h6rvkaDa9DHrJ8p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVXx1PUGeL1cS6fPGc7vAkda8lL5f3DhjGDHiHkYDIhtzLV6cM
	Wuf3oSleL4BwMhGCpANUNIGzFR6ihw1xV2pH80OqR9K2ZpIH5w40ZgOc
X-Gm-Gg: AZFdTZcU/0sMLIIu9cvEhpS687lAsUSjmISQ+qgYO9FugliQGIB8fFHWne97s1XVglB
	yaKjNFzEesuIf8+sfKXUKE7loD46N9jiTeHRaPQ5IFpfz+l6Exr65VfWqs9JtGPVFj7qEmgOQki
	M2QLA7oqGbsx60cyWQmNG7jAoAjk2hwk5BfrlcHYOf7OafNglPt8jxQrC5Cj6X+78trkamqJs0s
	XbFMcPL/59AnfX5LRdPEN263Co18Y2D6MMq9NSa1EEgMaKY39XrERTYuDvdnNZhQSPahurICqQI
	JFr6E9tOnNqRmDldzjVk2gKsMRwyn5rHWc+K1rhbxTye4fOD1uZe+AdYJt7+od6bPWnGD2lOJ2e
	hnjxThZbyVhzw9xqFVX5ic968sIKucTR+U1Z+vGjGkX69y1Kutu9DYy5VT8PNrZfK3eel7oQHgI
	Uhihq1m6lxdIthQ9P59tOXFZx1g93tjKziMAMuSbAGx4j3bccQlgIB8MffoEc+xyOR01eFZCnvg
	UxKF0wfdYZ25Pw17822UQYnfGsFytu+OVPVK5WedAJWsZk9iUdyGWj3ZAGW7R0qGcStKE+pJiZx
	mdYGHbf/tWYVedKYRyisLTo4SzX3h2TZPkShmfir9Y+94eTSbWEvGqhvymo=
X-Received: by 2002:a05:6a21:ed12:b0:424:9fc7:c5bb with SMTP id adf61e73a8af0-42cb7979428mr612842637.69.1797655707549;
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm485658a12.15.2026.12.18.20.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
From: l1za0.sec@gmail.com
To: cel@kernel.org,
	jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Sat, 19 Dec 2026 12:48:18 +0800
Message-Id: <20261219044818.3929348-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

When CONFIG_SYSCTL is disabled, register_sysctl() returns NULL even
though no registration was attempted. Treating this as an allocation
failure prevents the RPC/RDMA module from loading.

Only treat NULL as an error when sysctl is enabled. Always destroy the
counters at cleanup, including when there is no sysctl table.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: ce89e742a4c1 ("svcrdma: fix miss destroy percpu_counter in svc_rdma_proc_init()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sunrpc/xprtrdma/svc_rdma.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma.c b/net/sunrpc/xprtrdma/svc_rdma.c
index f67f061..bfa6741 100644
--- a/net/sunrpc/xprtrdma/svc_rdma.c
+++ b/net/sunrpc/xprtrdma/svc_rdma.c
@@ -213,9 +213,8 @@ static struct ctl_table svcrdma_parm_table[] = {
 
 static void svc_rdma_proc_cleanup(void)
 {
-	if (!svcrdma_table_header)
-		return;
-	unregister_sysctl_table(svcrdma_table_header);
+	if (svcrdma_table_header)
+		unregister_sysctl_table(svcrdma_table_header);
 	svcrdma_table_header = NULL;
 
 	percpu_counter_destroy(&svcrdma_stat_write);
@@ -246,7 +245,7 @@ static int svc_rdma_proc_init(void)
 
 	svcrdma_table_header = register_sysctl("sunrpc/svc_rdma",
 					       svcrdma_parm_table);
-	if (!svcrdma_table_header)
+	if (IS_ENABLED(CONFIG_SYSCTL) && !svcrdma_table_header)
 		goto err_write;
 
 	return 0;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
