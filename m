Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322370;
	b=hyFfWpE4Bt+iMihOXM9/ZS47kZmVQlAKvMMFW6qYu9XCGAX1jPDcJJ/M9LvHnqOkfY7C
	 HDftcYBTY8D1JZcrhi+7EQZh3owqMHtvXsfSYgMRv89Jy6gPuAticn/MKrUJpwMtavUXy
	 OHOlJRMN2gQIMQdKsBB8NjIULvsMbTlMKXySUEchv998zkPuIRslKLlPixoHK43Z3iPDT
	 vPolHNHQWCjDO+VsYla2Ji9faPjg3o9bpLY+/GhuqqpU0LYRkzgslBu1cnG2M+HzY/rWB
	 8R4t6NXVjIAhzERw5TTpsX32MCEKErhZtGDgNYjTH8N/egSBfJ8FqVQCZt2+NM8q/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
	b=giBtdmvu/IpuHwhYFebcy5NEu/P4tT+cbxKGmsztrTsju1xrKhDueWKGv//pG0OdQdqo
	 RJRmszCC/AF4oEGRZ8mUqZYKWFc95fXaCZK4iWkmGBBBk8A6ET5nThZQxdhUzuAVkwdtT
	 bjsd1TGkBfbQSuno4EW0pDjYpriAZPcyMwxbzZ5O5HHtknkDrG/INT817UAXbEsdXaFtH
	 3vkbcacu/FEMR994lqHjZGFYF9AZQGlwH5GNPwxH5HsWuQ0FFImgqggUwux6d12olorUR
	 9+sbcLzZuDLNrreqdkNpouRo3uIRJ/C8oVkT9cXLpFi+MHqxquWd0TKKkbgD85vmArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A37606A6AD
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A37606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so95294eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322369; x=1797927169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=AKhYdWX9FchYIWQTPvMTwDXEbXPLEtOnf8rw5vnuYN+/lVdQvY8fR4JQphXh0aAhhf
         xQVAiZXCZZq8/Wx4JFnhqPBKrovJEVOlXYLV+du/fsWoU69y0uFXXCMMiOyqr3LUqetT
         SH1/1x4epU65WFXLmQ+BQEIg2oZPepuZQL4JO3badk9wteTsRB7MVqb0lHZ8VwgTPFBY
         hJNM70pJafKAHWl1w6TihQ4zYkSLVPPqJZBAxZbfsi+Pc9yZqL2B78OgRppH9scH5IUG
         mfi9e/M2p8vHZ/9/l+lRm5vahvTjF9D1t2F8jWEl6KcTH8FuorqU6dtdIfcjXk1k1ZzG
         mCEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322369; x=1797927169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=bYonlgdgeC1hvjgBiwafb8P97xl6AH0lgcKWbrRLaVLOHno+Ysz53AwmTPZHZzcFBE
         g36UylcjA2CZ7oIxRyakmnTjLD6pJJMXa2AkVeH+rrdvbZ+v+z9hsP8sv5Fgd4Fg6DRG
         TNfVhtiFTMBUoKr4fOUA/k1Rn/ouuTRM6Cx+QTC6NUdkDItrkGjDERgy24/TsbfTfGuR
         wwzf4bJZhTr0vFkh+tT2pEOF20mSuuB/Z2iVLFSG2utZmiO8iAagbasrx75D2xq4XtlN
         BXrU9aO9+aVNBbELb55TycFLKs3NJjIwcksNSiRMX6z40nCEtqdwy35CArdZL077Oymq
         +6IQ==
X-Forwarded-Encrypted: i=1; AL+hErFxx/3AdDyP31Ea8RsCiL18NwjReDw8Zn7lg99mXixnAME2Mj03f644ZJKSwg0+aOVcez6s/MhW82c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHDvH9+FqTBoyt90yjrp1PJGMjan5UapPLBZQQaNugoZnd47QE
	E0kj4rGcGbqudY3xSMHCwMN03Rbo1/IzmHkOuvcceRqSmNl/HY656zsY
X-Gm-Gg: AZFdTZdrNXcg/dF8pOMIw72PSB7vk2GiE6ErT+/uKYTGjYebTRvsc0Ef9iqN0Fegk1e
	XGxeollcHCD5TOhyVa8wjcoMud1sVWX4iJ8xErx8aPG3qTBriVZdynJhGTQvwfVjr3ZvnutZHyw
	s4pGPFnAmhUDZ4PrEjb0jfFI3AlzayKZtDp9gTwmMEO+Pw4IvDN29YUFLUsKhvXSPlJa0AWIizS
	lOc1jrHN5e0YdEXYEk2q4MblFY5/+OdImIbvHH1hCa9PppQGBiHxhfozJHFa2E1ICCxBmQMZkjJ
	ywtyKr8nEbxgU70Jrb17LoJ72jSr51lslWCwkaDifOuWnNirhb/Ta6it/sxiG/qE2VnSnku/FFB
	cTHZJhaFeLkKz+dcZStySQOah+Pwo9KcWvAmDEauBlY98CSQ3Qm/DcIPeEujDmnIpHKcYEVxlGs
	7vjSuA/Mjs33QXk7kvDnMUBbjEeove5lBw8YMsKSd2/74qlYOZwaSax3SPTKJdOL+JUltV3P5Je
	TVpv1y/C6ibny389jV8SLXdwt2YXmCy78gDR+QIGM2j2AKkyOcorgr9gKHnNDTf5zbXlCUQlQZA
	MlNRbAtcblCOnLQnKUE/WEoQBWscItE1k2BRyHlvdb2Z0RdWWsfnVvf5aZPAdukusEQ2kAPqM9y
	Yv+ENFfY2Q06/FT2+eLi288e2MzX/RrQm7JAUj7ekRiDtwvrGg3DeDQP4QsU=
X-Received: by 2002:a05:7301:5f06:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a40ba74b3mr2018892eec.28.1797322368955;
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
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
Subject: [PATCH v5 3/9] filelock: block new delegations after a recalled one is removed
Date: Tue, 15 Dec 2026 08:12:25 +0000
Message-ID: <20261215081231.96219-4-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its inode in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 3435f012195b..640117dad3ca 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out_setup;
 	}
 
+	if (is_deleg && delegation_blocked(inode))
+		goto out;
+
 	error = -EINVAL;
 	if (!leases_enable)
 		goto out;
-- 
2.43.0

