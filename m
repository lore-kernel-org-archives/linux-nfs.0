Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590653;
	b=1qfRVMsSCaXHKjjGSTdCUnDenn2jWr+rllugTQKJvxvCirjp3OiqixitAf4VHtXfVDgs
	 OZp9miz2IF2gEgMChQOh4Vx0PUrmjt9D/QAiWWnQR1u/iwzca+WiNRZy1d+NNYsBNBkPY
	 ed2OJBtfecxWyYFyeD21znzfbQpttLUgn/V/y4hl6jTQgGYunLcbJlgi9t1HaEEtQSLae
	 vKhq0Yv4cjwlvcbt7yXOIPEsU2WBf43eQtWr433cMriv8SVUhvp11F0cf5ScNaQb+ltQs
	 Je+lgdiB6Pu3klc/ehZPFHqKwNvZYqkcrtab5+W3ePBeHi1IZsftbuTHWAeYD/nOJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=tu6bBMTvbAyw1sO5OdiyFxULn/Pg2Sa5BAREIMetXWMe+xKjkkSB5wMW5W3LW+Ze5+VO
	 19X8YqmwdgMeU1a7Ew5shCTYeu8WYF+9JhscG2p7Jy5MgTCGlZqdjmaCAKVSV+DjuU4gK
	 znWPkW00g/UArXtgtQTGVV3LuSYaNdEMIPcZ/iKMw+sNmG2m/P+0Pu6juNOr+qnFm8hhr
	 5Rtm0czaVADpaNl4G1AV3oltQEOrMu5n+3vBs5Th7WaxmJ8SLFV9zkJoGQQu5ZapwUzHM
	 Q6+XaJ8aaq+r975DHoHlMxQN+EcVx7XtujjSTpbdYNeKb+4m7PY9vdEz3zmNVaoYH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2237160A3801
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2237160A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454951eec.1
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590652; x=1798195452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=uBrSeVhDzADdoPnaoIBjnGqkWwbhkWGsniChQoyTLVeHv5XXJRDXQ1IW6J11jdJeVC
         DKYH4u01eLq2vwSrJnTL3qwZLD5Ew+P2y1f9+OAbF/pDVCGTbXfOJqxg2d5nhVOdoABH
         hpcLPrs6O4SWR4NHvb3BYBjNEvB9y3aaFkzgOlX0MwuCcog+CNtoqwGM7S13QXq5okGG
         mZtd5CmIlrF4whpgPBzyETxVPDWQnGr5r5cp6e53DQ0WSufzVoSaD2DM1kRf9TyLWY0M
         7UgQuiCLo8djxyHWvBDn7LpKGci7qdKti11eUmT2cp3hYV5Tj8YsJwDvIlE1ebiT1tFv
         irHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590652; x=1798195452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=emtPGBbUzFI6Zj29NYXisKRvFgbb41AkdavdPocRZSDk2BIdzx2aVP76OIWZFtmnvC
         cTxj+7h2OhvURox0qVjT7FXmQXhu/TFUNJEDJq5jgosLZM7DYCKBeNOqZWicsK+rCmJ5
         Bbg9aRU3A0j6ZVVASQonz2FSY08AOIGmMZKtHWO+ogM8pIa/mhCjDP1s/UKjpheIJqhg
         yWFxUwa/rTPvVd+8C55GnmEVkHYBkRsMhKrOCEmaL5MoUIpbce/qecQZxQlAjFnOG5vo
         k8KHTV0mZeljErTASaw7meafphGj0Ue+Ek6JTZdUus1VANG9ahfU/VGjjNkpZcKlbcyn
         Xhfw==
X-Forwarded-Encrypted: i=1; AL+hErEoyVGzhmQcGbNoivZiayutF9J68/tHOUhptvQkqoQcUexCVRP1W3tsWBhp4mwJBnKQM/hRojbr5Y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB3pUhtGg94dBl/UGzMfQ/erYjTVyMu309OAkgmmPasjAGwhdx
	7NDAZmvITEg61XwJ/JfuIJU+e63mUyU7ZkWcl81VOdCxzqdhX7PDGN2O
X-Gm-Gg: AZFdTZdyRtV4BJ36DJysdCVjz3cgZTiEtFDlA0K+xHXev0sADGs8GvDFp1CGvWm+epp
	uekuqdiarPrTcd8/Yq8otPVEwQELJE53Kx6ZvymfObGfo1qVjwx7wfGAJB8c4Y7j6gT4kMGL0Jh
	D4RBtIry5J80Vw0imnqOV9k0JUEKA8SdgdovktwmivK2dMxYHprFnyGdsvmfj/ivnLlBqW77UPc
	G3cLA4Ez0AAHjdI6GprCaToIJqucDykbpFySFprcFHwtpwcOGwKDobLKNupgu+inE/eNsPAClhu
	SFLhbKqXE6owRMT+TuCH6pZw8XO7OvK21hdClPjyd1CrsCB5deYAjH5mdmrWUHfzzVWa3lnIxAZ
	ydgHwt2bSgeWt3WRVRWyY6dMXctETCJVVfhwBsOWGVmMCDAWtMOPxlj0nyRGXfTYarroq6arSVN
	Dw1MX8RvKeVQH+ewiU8JR1vLWHlqtYVnyWrpUVqWz+V3hodOjdSdRFn2mvn6izp1iE3QKGmrZMS
	nXBOzsPO8DASWmWYAwW8MojuJeWqr3LUOEpVEDnEEmZW1WIZM5yW70PwwALcUBpnVML8AzomLFw
	syEAWXRFxuVPT2i14/W/z/0afH6Fn/7UTmnIOrrHnxFARtTuAEaW1/a4WGgEuDQW3tvOdf4GBaf
	txG1cxqbyooMJPqdZ9LL/zoDEqNxI+HzQDx1W4gFJTuKb7nenN38lECiOT0E=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr5505992eec.12.1797590652096;
        Fri, 18 Dec 2026 02:44:12 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:11 -0800 (PST)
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
Subject: [PATCH v7 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:52 +0000
Message-ID: <20261218104355.47010-8-dennylin0707@gmail.com>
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

