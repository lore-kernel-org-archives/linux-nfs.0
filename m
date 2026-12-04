Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406129;
	b=CVFYrfLXcELHHsY4DtpmfjEqaOVmjpBPByFPs8H6o1THYm5hsS43trvNcE8MDJ24DXhR
	 7qhNRzawygXDRDDgHUtkbM8u1BTENlh616EC2QnwkBSS4IFF9pp1wmKgwNFx7TIj6Iytu
	 YtLQmKuHKuvPHKckkUbwLi/2ftucNyi3LBh/kp6wvb9OvR3DX1rW1q2X7/F+/rTN4q0FD
	 uOGPLnXxgHhFP2z3KOBA2H/qyojAmZ6RWkpicWnQIQVSK5PJVgY4JZTFM1SvDhzGyVUx/
	 Xl5MTlugbweUQFreobZai3E8TSAgrFhHIY/rsBj//kiGWQW1aNHGkmIQKC/akQ/Pj8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
	b=burlC9M12TLb4sLlSL3X+n4fiS8KaRP+vs6hULs1m2P8OOdeT7PsaOmu5GS7pGJZzMZE
	 a8KleZCXgfqc4oEVk3dSc/tC05ccj7we7ORlp96/l1cfvWpF7H7YlviQ7wyr9E3H5ANHv
	 FuESjwmQVyfmqpJtRB/coVsyPtQsLoiPPR3BQw1q0U3zQkT9ixk7qMcwWIxGvgJ6RmV8S
	 nKSAhyInEu3WGz4fefuFZmKubUBRefH9K4iskM4vguRog+eiJ6FIPfsgXzy7JIFiU7dPF
	 X2IXnN7kac34EkwIg2y7T4LmaQV2Vpp80DXuxWGGnoA3ruSF0LNczGnSN2g4Mhi7UiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=bKMz27fs;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4023E606A337
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4023E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=bKMz27fs
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4b190cdc9feso863335b6e.0
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406128; x=1797010928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
        b=bKMz27fs4iqXANDpV4tE4qucBhLaxnSSzzwDkF7dsGMu8IuABYjzbUQ6vf+/QPYWH3
         01QR8WI/K3lZEqMd+WargSomcP1r+V/m+SOFTpfhbBL05+8g5PzkClE2uuog2kIvycBr
         MXwa4qOhCFK058cNKXvSUB1FI1NOREfjl4ly5MEKySYsTeYxFaS/u+XXZQxsYvbb8tih
         JFy1JLJIk4mOlHK7Lol5WSKVhJrIAY9uNEggoTnGdMaDRbmtHkjNqx0xtwSNlUZxeFZU
         yvjgDCH9VTF70DPU3l5wNIPexgJQKivXmBHwwFVT9QUCcvdNZS6wCCyEEnGp6WBP6TN5
         ZV+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406128; x=1797010928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
        b=1jAIeJt8YGCXMY03tPlMMQOw4EciTrQSJrM7Ng8SzUTIkhHiGFKzrR32+XRI/SU8Fb
         yNVGJkmtgliKRk9PdpYwDG1I7LuthO/J97Y0Y6wNEGlPf396K7WQsta39T0ie3glrvQJ
         q6G4wnCDYFf4ufVjDy3vMjpHI6vXrNWX1SPik/I91nkhQe3429StIqoVChtjwCvmzBFb
         P+ZTWDnwpzDf+x6pFwfWBV1Y5Ne02ZXYXFxWK/XCTolDS8FAuXSASgl5KtqyJkfEy+rU
         cqcAy7EatmpeZBdpFmm/mWbFgUBoy++SOQXQnlwTXKu4wO8DtkkTTDdevBOZuDrlvPHf
         sHiw==
X-Forwarded-Encrypted: i=1; AL+hErEq8GR9heJmhl4erQg4R2wmyXneH/N64rMVwNfuEbOTqw1WRHWvHAx3wnMNw04IsioUS+7BDbdBREU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qDwVZdwSMMOx7Cfd+NABvULK/DY7iYIwvQTH7fVuXTbYDXg6O
	ABiYMvDonsd2KFJfCs6+XMoNz7UvMFxL7oZQPDd6EQCdc5LVlnmop2o8hM98g+92LD8=
X-Gm-Gg: AZFdTZe+ju2Hdw6k7zMoZaldORTGYMlvYoLp9gvG8FO38/abpEbWBaCisNZIqJljfSJ
	P/p97DAaztWywAf8yqAtS3NFNrh6+I9wKc/+N8rqD8d2BqaeTPtmsGReXOCAP2senWSBSuBEjpP
	Sv1axVgKhvvahcEJ5xoLrhB5ObHUpMPBGevf6p1Ojpe4D/QapkA4YnlO679rrXSvvZI67QoRujp
	vP26A3c2WXy37xyeSyIpz4dGkL/+C8wrIwbnnmKOQhLI/G3swaFRzFfNiJC52CEnAojlJsibVAy
	H+G+dJNxn4OSch8+wVfRcOja62f2OhTLb2BmzSzjS85TvVdO+v4c3dE1RBJtE7M5Rg6c6izGI+G
	iAenS49ZlyWP5+piAuatmk/ZZUUpR1cXxJ3bUgYDWukSCGmReNSMYJucWFxEqYc3TN3DgOueoG7
	mIGl1U1/q3/9f+DYbsA5IGP0dXLXGC+lF7E3wOg+Ai72TXkoExrEDKnsNBvPPzwwDtbiZuo+P+l
	soY6PkGVlkfV+F9nLr3S+oqM0p5MK/AuYThDRF7T3aMc1q4znXxRZK8lKmbsczOoLsNRGbwHH4n
	Aeydig/GxjjGqCO2hXvo/syrwskcNqKkR/u8m0H7LFCZSaQBg4GrnblssomAoPuYuq3HJ0Pq
X-Received: by 2002:a05:6820:a78c:20b0:709:f34e:e466 with SMTP id 006d021491bc7-71bf22e8043mr1597120eaf.88.1796406128059;
        Fri, 04 Dec 2026 09:42:08 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:07 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 02/12] NFS: report the error when an O_DIRECT read's requests are never sent
Date: Fri,  4 Dec 2026 12:41:53 -0500
Message-ID: <30ecb529c450df3ff8d8e01c3112ffcf762da79c.1796405840.git.bcodding@hammerspace.com>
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

When a pageio descriptor fails with requests still queued, error cleanup
releases them.  For an O_DIRECT read nothing records that, so if none of
the read was sent, the read returns zero and the caller takes it for end
of file.

Record the descriptor's error in the nfs_direct_req, and end the read's
count at the first request dropped.  Most often the requests dropped are
the last ones of the read, but a pNFS read that is resent after an error
can drop requests from the middle, and the completion of a later part
would count over them.  A read that got data before the first dropped
request returns it as a short read, and a read that got none returns the
error.

Fixes: c18b96a1b862 ("nfs: clean up rest of reqs when failing to add one")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index c771bb1b0730..77df7e3b8224 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -333,6 +333,14 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 static void nfs_read_sync_pgio_error(struct list_head *head, int error,
 				     struct nfs_direct_req *dreq)
 {
+	struct nfs_page *req;
+
+	spin_lock(&dreq->lock);
+	list_for_each_entry(req, head, wb_list)
+		nfs_direct_truncate_request(dreq, req);
+	if (!list_empty(head) && !dreq->error)
+		dreq->error = error;
+	spin_unlock(&dreq->lock);
 	nfs_release_request_list(head);
 }
 
-- 
2.53.0

