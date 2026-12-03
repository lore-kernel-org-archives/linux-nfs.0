Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306231;
	b=OhyoWgKoS5SjNZnP1Xmc+sEWOlLSL/2+U32x4jwnQPXTrJUZOoOLCzqcENkNCW5RFUxy
	 8s4bOp2U1thGJAtkV06HdgXLgTwbvOcTAa7a6o8hPLUyaNVNs1vJjuxvhRZI11cXptYhB
	 mNy/Nolh4prnlXodX+il/OtVmGGvVO2GMLbF1Z6qK/xF6UH0hRDATgfNZnIGUIhD2Y0ip
	 7kHKrffxMeXXyOCNpGWbQN+5w6SdXs+VzwhzZowq6+i0ujWi0TkIlEzti4vrSQdDlD4r0
	 ++t0yZUNIPbBOhm4vmYAszqa2Go5orGO4VxN9n3ZqhDwNnhUBWZHJiEnXfg27ptOCpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W4ghfzIIgW9YjkhS+dG+ejprz4kytaV9fLkb0qmdO0I=;
	b=XIRYmAUSXi9FbBdVTPtcRd0PlA2KxGb+i+cH5jx8JJvmhKqV1nr5KqwrQCxwW+KNsSZK
	 xjRIc/RLXdGeJgTegIKdynJWj4Eawi+m4VSee1q5HQIi8qa4s5Bzi1tzIqIzHpNREWDhR
	 OoH4LE22LScI1+0Qor5ZcZ3db9MhxLGbL/E+3mY9zBRp10HZyoBCM8nmoEEvTGWUyd59Z
	 29VsU4XMu8MH+lhDcoKtSMQuC12zH9xNs70sRkK0nvsEqU3Q80BPJ6GO50jhQKVXMLmMR
	 EB1N4EziekuU2ypkpay1cnAwLIFWi/a4ZCgHAQ7eyDuwvlPG5cCQMe/R2QKP4uAlGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=epwXxeyI;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66781606A338
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66781606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=epwXxeyI
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4d198f1a591so14219828b6e.2
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306230; x=1796911030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4ghfzIIgW9YjkhS+dG+ejprz4kytaV9fLkb0qmdO0I=;
        b=epwXxeyIlwCvkUf/c5np77AeSzSribTtDwb2xAzfpmqpFqcn4a/riSEqTN4WWA+bV7
         WDb0Obg1Ztzh0j1goIrC91m6uwpTYfLD7vLJuTYYgwvbaYecrD6JxkGvAm3T4Uodf4D1
         MtPOT6xBTxlD7oT2ayPkaCi7VVQNKdfMo3A5/96zLMYyrkqgdrlMZ7P620mau0jV3oDG
         rWx0AAmuxvR1+XIAB5i/OMuElWhKhpmEkyjcffIEmANnpBCXw4oA7fQOnlPFZ4VuHLs3
         FvEMNNzA2/qOX1hIVehyEZZCWGPry6u6OroqQB5KFgMrxlrCZVwjPPq6X+GJHHtE0/nx
         FDMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306230; x=1796911030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4ghfzIIgW9YjkhS+dG+ejprz4kytaV9fLkb0qmdO0I=;
        b=tP7aO+7FpncWAhDf4W7SdJVG+aPe2psrHFV1ZJgpZqy6UjoN74EE3XqNZ8HTga1qEb
         KFPs/w4195Ug9dmBdlE0D36MGIrWg7ugPV6ag1sQgLglaDJndq/9BXeru+4UGbIMBjxb
         J5Wb5S1rAVU78ibdW8h5mFukxVDXIM9hoTIvZCsGjnZC2gb5n1WIi5Iae9oWoNY7oT02
         bYZMfF8Wjzci+TBBvIDS3olieZhfjcok8/wAu7KP8rOVUVi+sXTGmocQ+cm21HTXBjiB
         U34ZLgn7l09SoygHqTvaw+O02sqMoT4Sk4F6vq/R46XgJ9jY81rHT0y96T5vo1Gjbxxx
         LiLQ==
X-Forwarded-Encrypted: i=1; AL+hErFx3GmAfbsNuxcJA3aChwV6xjzokA1cqc1ixDsBWwuR5cOf+tdQ2wZin+mv+aFyhs7EJJGK3lC3k/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QhZQ8sy3t97+YP1cU6aZQeA2I4A4u5yLeG2knisAJIdbASPEi
	cLpyNCjCgkyleH56m60oT68M1OP2ECAPccs2cDmC8QInW9OotW3+u7E+Nl8q8Q+VQuI=
X-Gm-Gg: AZFdTZfSb11t75/qtgpCaAepD4G4rR0zBeXnYZ1YwCsKIS/CYfaHqHQB9ENFC9U/zZb
	KkTOP4b08kQESDJ8U3ei9W8dZxlAnUmIQmHPf+xd3ag+ovT3MjoAIuEVZJcO1zi0bdsGFUowHUA
	Oxw1bHZB7RjuLep/wh8+IL4Nf1yetomJZFUnLFaC0wpFVwtcpRxFGkap7IGeKjnfpywafu07VQg
	K4+wyeZaMqvRvC2Q30uJJdu3LkRdaBmpxEgkCwh8Clh0t6CGCIEkG3MAG3cYA50wyBODByuh8l3
	sGR51GkhcGZota39xWKNhkWPMFCvNGWfOm0FTyC8XBFVYQOOrU9MfBK+BbKpez+QBSld8S4VhbO
	0X8LMKmqRT+TBlvmFGQNtOjNCYWyCsyYka8esIoluYLY7ZYlzqat57GR9oqzFmBsWX1tKtbvZz8
	p4Nso37kbZbZ5MWgUSpY6R/vX3WE2ve82cZeMkrukHY4pAv2QuP24YOKJM5yBhX2uqYbkEY0qpO
	bC1uNXsnsQB8N+af1+UfIHEoaaLCD1zz1Apj24FMKzAyQLleE1243/hE+qGHt7CWA1u3mUMhoa1
	9zmFaIiqHaG4kTEOCuuzH9XcHDld0PCY+AxMtd2nlE3BXLvaL8V6u5hIJ9kqJexh9g+1aEI6eeh
	pW8m8gIfaGAM64MKUWQ==
X-Received: by 2002:a05:6808:1711:b0:572:878:fccf with SMTP id 5614622812f47-57a0ba5a8bdmr41635957b6e.59.1796306230292;
        Thu, 03 Dec 2026 05:57:10 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:10 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 02/11] NFS: report the error when an O_DIRECT read's requests are never sent
Date: Thu,  3 Dec 2026 08:56:57 -0500
Message-ID: <8316b8dac1b5f38b3264255f8579c249759099cc.1796306148.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796306148.git.bcodding@hammerspace.com>
References: <cover.1796306148.git.bcodding@hammerspace.com>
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

Record the descriptor's error in the nfs_direct_req.  The requests that
are dropped are the last ones of the read, so a read that got some data
still returns it as a short read, and a read that got none returns the
error.

Fixes: c18b96a1b862 ("nfs: clean up rest of reqs when failing to add one")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index c771bb1b0730..4630dddeafa1 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -333,6 +333,12 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 static void nfs_read_sync_pgio_error(struct list_head *head, int error,
 				     struct nfs_direct_req *dreq)
 {
+	if (!list_empty(head)) {
+		spin_lock(&dreq->lock);
+		if (!dreq->error)
+			dreq->error = error;
+		spin_unlock(&dreq->lock);
+	}
 	nfs_release_request_list(head);
 }
 
-- 
2.53.0

