Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590655;
	b=hargV9SXv1h5HCXSNY3jdQvkkDhp0ez/d1Frb6epkHJG5Lk8ZgOlwg/W/azMyaWJGk9R
	 JeQRNNFIAEyulrj/7+mVY7N6pC7+VXRvAEuHlE5EQ9vplj9x+CKe7EKXPjMq8qE/CwUq6
	 vw9IKSieqHX7i0tRV3sY08ZdXAslGinMPg0sY9EcH484BUM1/+P44gSabTlv8zo4kpW6X
	 dgD/pPx9ue1decVsjKRXSTFEivRBtsPu1nsyrhQ+Jb/yAvsh1voMJmeNkgdA7f9MRcZyi
	 9CAEMyRL6ut3n2k5R+n0t8zjE1QTKf/9ndKKPkVumcXrC6oFAv1P/2TfP+noTfdIkEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=Q9hWux+IceIcok/CNHHmTmavB3VwW85xfrTv11wh/KFeZCSHraT0EcvsRoyLm+1hvNlT
	 d1etdFqS0Ykew7NNlWNTgCDhJEoR5bGgTl+ZkkYVvR+xdTUPsniG8xIE8eYMHzQZDTBRh
	 mzq0qdeyIlvnOQPPkUJkqO9T5F8ua/mEidUxk9Hz0khg2RZex7msxgoTLDuCk7YdIMzUj
	 hdyJGICw/9IeegUl05VYJAHpC+hx4p5S6N5m4Ov1IraKZLkML43PhqQdvZj8EP8elx6Ez
	 mjUnl6M8jR3Fp73NAPzEcFP38tRctYkbtWgIG+42OP47aIYtFj+YIhk9cthxyvTIoCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4748760A381B
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4748760A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472040eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590653; x=1798195453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=oFFxBuwfffRcK8NGR2C9pYHwfSL/uAzAwPI73UEtdZvcWuQUuBBI4cfFIy+lS0sxUS
         Ih4p5m+X2qnpS246moHOBmN3P25V/i9qanhRr6ifjALYHMIVIury6G8dz9VG/a8UTE5y
         w2cylheOTx+pzP84ILzV0NGcXj/y4n4+R/amil8Z9SCV5pZSrE3GJMotkIjMj0+sj7zr
         nIU4In6KvKWczTJ4VhUmHaI90npfZo0wd2G9fH/1d5bpk3vkwk48ZegUMKhgp6WkWme5
         53dhIeUxsf3yiOLh4RlIQsH7joVNQsOpCuSY0jyD1dYfJ1TlSgU07HvAsyChdJYgbIRw
         VjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590653; x=1798195453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=p5Mj0JqBmKhSfxaA7e15zbbM16TXMWxBxETUo9hEMzT1EZ3WO6RMYRioUe4eK+H3dr
         7L6gIEbcImEbqag83Eijx/46+/DbQYENgwweQ5RPLSvpijlE3nkANc6LtMe+Wc3cJrbs
         GGTINokIFm5i9J76E1hVGjOgrrnphejb13U0SUZ2q5/a++6jh0fd138BgVliAEyC6B2p
         XbDPzrvY9alXc44nKxgcwdc0u16WXz0WvbvUXLJTmoq+ZD2w1VUoXhPPidJW5y+M+X7h
         3Yc2TxEESSyrJXb3/mxM1ray+2eE2jG5uAdet96men6LcJ8BQuLj1kuO9/wwABPzkaXL
         LRlg==
X-Forwarded-Encrypted: i=1; AL+hErH7ISYunokgCoMrWoQ2uBgQHMUPwSZTiUcfYIVZtOypeVV3ppMHJ4bvrpYGLaTlrjVwuwcIEbvJOgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMT//D/g7+XCDFrFSqhcA7DMasRN5fjx696CnFxTN1+zXmnX1B
	YKtKtz8Nb6D45WQUhjhsVzxwFAtP/JjxH61KNIznc4GybFxF06GfYsWR
X-Gm-Gg: AZFdTZd1KGP7XMd9sCNrLpyJFjiW9YrrN+o2ow0aMqzj1VKGiW/OZSrk/PFnI5BNBs8
	k02mkYITvU3KEoMHJ+Wz+u/rzQqgmWL6nvLt5U0sY0IezlrELbptSlDXt/YneKh0pPIDXJLtOp/
	jF+TwY+I5+mGVVbVCuUJ/yJUhaahq5ElnJpYwBh6fNIMlxvbZ0lNDLaLZdkMNq5QVzBg6prq4b3
	KiPhugIHoyQDNMXJaTaQ0Hcm/t2Lbz9TY3U83xq9p3TB9BBTOern7O8LJoT85gV7a2KdWYt98hC
	zLAO9cM7Xi426/3eBSltXqqtaPLyM/DyR7mU4Xikru9Msowy3WWO8NPgTfULWbWPl+6vz87UQkc
	KCbcCkldjI+gDGk6WUiaNfaKHkrQcCEfjZHBBdi3dkcqkPsv97HUVsohp2Y8ZePtoRd+LzHYjPO
	Xz42QKaCjTMk5TszmBynHSx/tbgSvfShGTJVUpWOQz1zGB+fdY4TmfpkweWOs9PgPPu1VqbJgkk
	0g667k+JYkHwFIxesSIExUUH4lImj+zDuXZY+IJWDw03igr7m3sGzP56BJqXh/CSXxJSkI+XTf3
	JeHh6cY1cX1x2oN1N7CwT/pwoVsuzEE8RqyNpFRMRePb+pEzVHWpOBqwI5i+bWc5mjmdgAguHQX
	KhjOpZDWzh7gfk89iL5i/INhglPxMsz8EC3o3k1WkfGdlWvKwCRn8GPSR5UU=
X-Received: by 2002:a05:7300:cd93:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a725a0768mr6730100eec.5.1797590653293;
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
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
Subject: [PATCH v7 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:53 +0000
Message-ID: <20261218104355.47010-9-dennylin0707@gmail.com>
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

