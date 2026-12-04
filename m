Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406134;
	b=lWbWw1Ff5vLYTO9AFmBu87n3dhM/76b8IPmwOr1wIBrS9L9xp9JA3GCZMbXZv0HAJQaF
	 AzsXlvFbuOWTPczaePcrViPqToMs6CnLwtbiKrKMjP9K37+Xy1eJCRjJb/id6Yj/BXxXG
	 AWkUyIJT5yr8Ci65OsXxF/iUtGTeSAfagEYZWU+gTYmcFFWOOW86rVx/mHQZ02rdSPKN7
	 5MmwzH7Goe6ZVSsTB3TAJ+MpPZdwq7IIHNa8kNCYqOyr9J5q0Rtw7pMWl+qnL9jkI0Wgv
	 +jOEm0IlK40xRObzVJX0yDlpxbFhjGTH4qT/SfajdTuGvrlQk2GezHVlyNQ1clhyAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GvHF6qhmUnArHZ1lPIdW6XENaFRzjMLa+/1aj2QjsME=;
	b=0kTRIKkmjfH1UC2lG0YB1abYCLM5q4N59sGTAOE+8l5AgUvbix4yK5Se2RafcCsV4ZqU
	 zJDzV3Zs7ge8X7TfrIE4mIawGIBr2OQvfznGtO0D6WF/tiHeo+llt54wdXI1rQtoVdBMd
	 GjF1vGHV4sU3UJetBp9c4iiVM1G6DtB+wrX2Xe/qpL5SYeq0jpXO4h8bldr43qutX/wuz
	 LJb3Kq/TVmeObtn8d/h8wQEOqh8DHYSYEardbvjC3M0KQOB8YA4n2gLJEiZlO4muvdhkY
	 8qN49sWtJCKSIs3ID3SmZvukIeDiBquYX104HyxNIQXXrZHGiBi4x50Jy2rLAwn9Cuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=LUlJyyoO;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3D3606A334
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=LUlJyyoO
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48ed0b68895so743335fac.1
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406133; x=1797010933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvHF6qhmUnArHZ1lPIdW6XENaFRzjMLa+/1aj2QjsME=;
        b=LUlJyyoOvEiklQA2Q68EnCYgb+nye6V2+lLCxJMpPTWAfeqpXEJpVzF8IaeQ+HK7EZ
         CQAiUq75m+DnKOomgAoZiTBGeyHKyM9ZNXjr43AgeoCBTbkAqXNwZI97qcAgas8ZkjDE
         tcEG/mzc6GjuiPAjyHwkD7g8dFJSt9mY3C8WwLj7i/BJU/e0uYR9WA5nrHJrOP/lKggR
         AvSYfP6uV2zs5ksRtq3godAjckWyTOrapl08Oq615MufPdBa15DECTx/ULO57vGeb4Mz
         z+zg1eTQiNAQIVMko522qiVtrSYe08cWadvZq9C4hbWLnwe4kEf/BDpBOis77ctHMeZT
         AA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406133; x=1797010933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GvHF6qhmUnArHZ1lPIdW6XENaFRzjMLa+/1aj2QjsME=;
        b=jZA2sz6YLVihk612h42UUd1SfNRUjpj1Plmq/2N83T0gmsqgnIex5Vwf3OdO72bmHi
         qzL0QD1zEAjnqe6WfiL208ggGt2DSvo2HfGReWJ7Zqe2JLLbcrqB8w5YebaW2juXtkQj
         84GARqwejfF5nCSON0uds6sc1/bNQ9FhaBUHibhBEuBoRnWGWSkP5MhToUVMsWNuYIzu
         h2TsScg0nGT3nGieDxswn0V5XAcMb4KHyRtgpOoekVMHKVAJ0wP9tUnFzmi59Dqazyw1
         XRL3wT2n/qyZDi82xIRnUeIDICRgkwyhWHRH/JD9hk5d95U1Rv2q/vm48eRL9aTJVLfP
         /a4g==
X-Forwarded-Encrypted: i=1; AL+hErEbSVV3x+PMZaJecnJhXQEKyIQpt5sO5/pksyBfIBRXjCYhRbPKkZNZKjDqpkf/0z3Gy/Ncx0SB3eU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NySxojAuSrXGF5F2pfJ8eJo6ljiaWOIYMIkk08k4Y2NgmabHs
	yDdynST58GpmzaSSEfH8ZneRfjA9Glm/DXRNFA7Hxkm5IUSCzknco93AT2BDDk83yow=
X-Gm-Gg: AZFdTZd7wYHZ0aT01zZaQzfgKFlotVeJpObt9cvyT4cFjwL+Uud9uHisnE91A0rs1aT
	ersKj7aH+A/A1A0GTmT/Zx778UoC500SwKfEkFItJhikMfWhrK13XmzXfn3TbQYX/fknv4yHXQy
	87TIzmtLhpx40TEbpLXX+iS7ofet1yKRKNiE51rDYbHhmolCwxSt9oqAcHhE0yRb1CtteQ9IPbi
	aBtPXVX7JIWNsw7oFM+0pAOI3VJrBN6Jrb3w2+4tKny1kT3TnF8nDiV+LMgU9utOMwpFiADmOGZ
	sTsLeTT4xPmXnKI12hmMZL2FI2se2/rJsf8g8nH7VkfQhSJSTPSKQqUROv73o5JUYJjSnquH4Eu
	cQT7LedN8SgczfliQNrf70OsfD0gIrlJWSUYAmZuUh+JolTJ0EoAW3BxnFfAjlS1Wqg1OTZoO9X
	Bl9b74A/F5rSJ0v02L1QK+TO/4gVUJ8OkuNJqGgeHcHwr2FU+4xOcjpYP9xBnb0tNy+u7Hf3rAl
	WOmbNB3a6aULef5fy4DnrSVYA+xjZl+mWN21zhhtIPXHfCkT/dFITH+hPItvyjnwb5lHsXvYZH7
	AC+Qi7qGp8wYoc5d8U9v5dKrMJpOjB3xYvwdw9+1xBz9Tas3WZ1kXb+PMJncEiOVMuxyCC5I
X-Received: by 2002:a05:6820:7091:10b0:71b:7929:cb62 with SMTP id 006d021491bc7-71bf206fc90mr1707082eaf.27.1796406132884;
        Fri, 04 Dec 2026 09:42:12 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:12 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 06/12] NFS: wait before resending an O_DIRECT write that was refused again
Date: Fri,  4 Dec 2026 12:41:57 -0500
Message-ID: <dee70f1fd634eccdd5525c6cc4e2bc01e84bdcec.1796405840.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796405840.git.bcodding@hammerspace.com>
References: <cover.1796405840.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

nfs_direct_write_reschedule() resends the requests of an O_DIRECT write
from nfsiod.  When the resend itself gets -EAGAIN, for example because
the layout driver has no layout segment to write with yet, the requests
go back on the commit list and the work is queued again at once.  The
worker then resends in a loop until a layout is available.

Queue the work a second later when a resend ends with -EAGAIN.  The first
resend of a write is still immediate.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c   | 8 +++++++-
 fs/nfs/internal.h | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 2dd78fc12e2e..66b87965e77b 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -635,6 +635,11 @@ static void nfs_direct_write_reschedule(struct nfs_direct_req *dreq)
 		}
 	}
 
+	spin_lock(&dreq->lock);
+	if (desc.pg_error == -EAGAIN &&
+	    dreq->flags == NFS_ODIRECT_RESCHED_WRITES)
+		dreq->work_delay = HZ;
+	spin_unlock(&dreq->lock);
 	if (put_dreq(dreq))
 		nfs_direct_write_complete(dreq);
 }
@@ -753,6 +758,7 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
+	dreq->work_delay = 0;
 	switch (flags) {
 		case NFS_ODIRECT_DO_COMMIT:
 			nfs_direct_commit_schedule(dreq);
@@ -771,7 +777,7 @@ static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 {
 	trace_nfs_direct_write_complete(dreq);
 	/* Calls nfs_direct_write_schedule_work */
-	queue_delayed_work(nfsiod_workqueue, &dreq->work, 0);
+	queue_delayed_work(nfsiod_workqueue, &dreq->work, dreq->work_delay);
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index f34da925f3d5..5a5c1b960546 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -1037,6 +1037,7 @@ struct nfs_direct_req {
 	struct nfs_mds_commit_info mds_cinfo;	/* Storage for cinfo */
 	struct pnfs_ds_commit_info ds_cinfo;	/* Storage for cinfo */
 	struct delayed_work	work;
+	unsigned long		work_delay;	/* jiffies */
 	int			flags;
 	/* for write */
 #define NFS_ODIRECT_DO_COMMIT		(1)	/* an unstable reply was received */
-- 
2.53.0

