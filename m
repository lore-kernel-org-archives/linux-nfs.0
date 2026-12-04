Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422263;
	b=Sr40vhCLKgHXuiv9u2597a0h5AE5NN4zqXM135Uj2DF+uoP9F1YlvMjcPA8bmV+lfAt/
	 HOH8NSww8XyfEByuZdm8MnSWJn5f3fPLQ2XMSVkqYwRIwxGN0dWzU4ZiQ5bwnG9kCrmhq
	 a2ipN/iVOdFO1Bq01GVSc6J7ACsaSEpfT4UEWzmrI+0Gw2EIF1NWFjQLS/xDepx5DuU83
	 cLPiVLbhe7OPXn8WreyssYEK1haKSqUf3C/kN+N5uZW3do4UtnREdM5G+HQMSckWRSeFI
	 FbdFR0O2dlzFdHIkd36w5qG9bb9TKf3BDsmi/epOUIMunxsR0m6jnKClUPojau1OtjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422263;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=kLzAZ313cyitxzVPOBgCaGs4v8X0CzZUaCPt0jDv5XA=;
	b=LxyXiUvFB1CKltdo32aR+ZC4ltdtp2vIcCDuPW0EQNFIQoBVcwxkjCCWJ8lszCsESjzk
	 MzFBkk3PKLOPgu/zxjeVRHR1LRfBPO+3rlct5LIoSWaToxNUZ//whzbap1Ms8CM9k+OpW
	 qw7vv9gZXfmGVAJGn20XbDj8JnVhIFzXjhKvgiU4b0YepdWwqgRSIdTRTTRk5PhUlosPn
	 FEgLohkZBin3FNiF63Zd9cLpz4HwPFb/mop5GhxCK0LZczoXKjfrNoH9uwSUIdTisQaRA
	 zXyZeSQ8vcQMvOptNLFwOn1TnNBKiQEer1q0133Yf1uCMD5PRgUWXcnTREfNLmSVi2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=T3Rr6UL1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JJvDASMI;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD6D606A682
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 22:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD6D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=T3Rr6UL1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JJvDASMI
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id ADE3C13802F5
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:11:00 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 17:11:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796422260; x=1796425860; bh=kL
	zAZ313cyitxzVPOBgCaGs4v8X0CzZUaCPt0jDv5XA=; b=T3Rr6UL1rjcBUGhkeh
	j2IbKWIxxcKZ2+pnbezc0R0gX/SI3fESMdyr9sxCxN++1FUb9Z2F9YtUpYX8agO1
	nluHvMpGwdH7/P350VmdksglXi1VTVPl3EOo/29qo45INyy0lc2i75S4Fo6Yyw3/
	29WqOJB20XopINiqbqv+wd5jA/DtqTdqtViDNNxCkdhb1ActyjRHq+vOxcRo41MA
	XoGfc3Ze0/473mWIQkHVtMRDoGBk1XwUfnGXLTkG9UDiJTGv8qfx93o0gFUdvZXq
	9Ymu8ype1rtfIBHQOXgK+uPJEXAQM3AUBhjaWU4SrlYB7UzZyeWCOVTHGCvd45GW
	UDTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796422260; x=1796425860; bh=kLzAZ313cyitxzVPOBgCaGs4v8X0
	CzZUaCPt0jDv5XA=; b=JJvDASMIuAZGBvY2Yhx2YHE/yxwDPE6SaGhcReiwX0pv
	IyVTdKhIEWNvToZEE/X1uwkHClfrESUQq+a5N0CuNSWt7nwP1JeLIserBKEejJls
	UmR2nYmhpeYShybg3Lt36C61okwuGEf1Zl+3aTpb7i4QMNsXgh+GmkTcNjgBGaDR
	zlta+ugyOr4swhKL7aRgmQ7Y9k2X0N3abRpq0skHZ1h7KFLhVPM4yzWqIwzxoRkl
	fkgTHELugQFTS5KBoY1iUFj3dsouVi5lCbf8pQo+CxqSjMvrYWK2uTHc5thi+4LW
	G/nfA+sDQgOj8ks/m5meMjTo/soP3QgTa5lWwUQrkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796422260; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KD1kcwpsR9EPJWn2RkSu8jqZl3S8pI9fU0NMRTEpTAOJGDO
	g4HNwQ01wGitoEJc1pbIyg1grNxcDpwVxm4O4uYJc1dwQZlzFBKOAYx6Y3ADMTI1
	7vC9F374osAhc7Es5YxDm4nOxeTmRjOcqCoGoPWy5hZpd5XCBEW1x5oM8a8sLvtr
	tgAgaAVlWpLKOFrQPAFND/mfmFVqDScx+77TK9gZmn2vg6OID6Kso1U5dsBZXz7H
	zKqWPOCc0JZcJA5LQDfqk41gbl7e8g4d8TNHwhDOMMPrGLmvJi5VqXtnsiX7IB2K
	QFFyy0WbDpiAktuDeLBMxEJa3fKsxLaMf4jqfag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:yjf3kVjQYbBVcn3VA+CEIH1LWzo9KWZEUlNfYatFAt8=:ZH29Z+ocFYYTKXjZumySoQswc104s9jn88kRwGyEdI8=;
X-ME-Sender: <xms:dDoTa62Zb_XxxH-8Q4N4cSKZvmFqdAYSJXDhjURsfIPmLdpuBWzw8g>
    <xme:dDoTa36woFEUTOM3Vm_LYU4daaQBN2Q8NcO8l8jaJjWdGUIbRoiG_6fis8ZwOWqS1
    1mjixb7Xt_1JirLb6SjQUctbRgiJ1VB_EjIrxHW-nTFXOVRR1meHppT>
X-ME-Proxy-Cause: dmFkZTFMe7Rl1EEqT8AYRvNl18X1SQ3QK885PwAPnl0cahv9/cAhvLfNFMS/9TWvzQ2xWm
    oq1WfluMcgeB2ydq7XHAU5z7TsKcGrtt8VGqQqkacxc+lwx7bBAEBV7DrEi8jsHNQE4sJV
    ZBfsOEYYzaUbYOLpQAtoae8I/scG5dTQdUA/GLKHrvmILJwNcE2P54QhHWvBYqwq3WCFrq
    PEYeczISnCQb8Y+CvQHdL+svvtpGH0/9Jw/7HBFPqkAf4H42zWPm8mSkRFgxotMzHMS6Ee
    KYDJjM0ACExawbsz66vNfZWyp957VgX61dbp82EKRMehEcwfXVNhhlXVHnZw5A5NuYBANj
    noVuRhukW8TEUhF7m9lnndgBBVTsQuzLVuS4HlU5jkSZt3g9etcMqBMAVzRQC7eQ4mphe/
    jR3vDUzF/rEOe3n172v8y1p3+oBvwGW0vsGWvQDryjOWoO8QcKTCcpAl1WNkDaWFD0LOVZ
    WV7cW4HNDkGW1FIkOl5jEkYq8YgbRFaN0YjiChAtzmf93xFGrwNap1fcwy3XvWk/49qDUQ
    fv9VKTNtBk73hDgWDSWDSqbvu74YVNxkSIl7BQE6ydDJT0Jtizd1yQ6YjKpT4viHTx6fvj
    M/CJVUX7IWBmn/sZFJUra1KkwocfsCwEzZprm6fmDYwQ5MrQ6hSv0+PmZ1XA
X-ME-Proxy: <xmx:dDoTa9bk-y6lBpHbc2H6cBz-m7qve261F_l6aBOxzgnw8YpKKzQf_g>
    <xmx:dDoTazeuiWgu4M8vcx58T-EhHSO8f0nQiwJ1zdKdqUHMSkaC8b5Z_g>
    <xmx:dDoTa2JVZRW79j-P4ESGLLnk0847M_wAmOFoAeKApc2pPeN_1eBeRQ>
    <xmx:dDoTa4KEHE59nGX_wwsPVLBYB4hgXTCVWTPhzrhZE2bzA1OPexrP9A>
    <xmx:dDoTa8CgHpGgCk54yHXZkkrBKTuL1X-AhAjWV-7CyvphT0haG-Sv5M8s>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B09F0B6006E; Fri,  4 Dec 2026 17:10:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhA1A09r2DmR
Date: Fri, 04 Dec 2026 17:10:38 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Dave Wysochanski" <dwysocha@redhat.com>,
 "David Howells" <dhowells@redhat.com>, linux-nfs@vger.kernel.org,
 netfs@lists.linux.dev, linux-kernel@vger.kernel.org
Message-Id: <20261204-b4-nfs-netfs-reads-v1-0-1c4b6379509c@bacik.io>
Subject: [PATCH 0/2] NFS: netfs fixes for short and redone reads
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

When fscache is on, NFS does its reads through netfs, and there are two
cases where it tells netfs the wrong thing.

If a READ comes back short and NFS asks for the rest, only the last
reply is counted, so netfs takes a complete read for a short one.  In
the middle of the file it fails the read, and at the end of the file it
clears data that was read.  The first patch counts all of it.

A pageio header takes its netfs reference when its RPC is set up and
drops it at the end of nfs_read_completion(), and the two don't always
go together.  A redone header never drops its reference, so the reader
hangs, and the block and SCSI layouts send no RPC and drop a reference
they never took.  The second patch takes the reference with the header,
and passes netfs the error if sending the requests again fails.

The second patch needs the first, since a redone read now comes to an
end and its replies can be short.  This is against v7.4-rc5.  Thanks,

Josef

---
Josef Bacik (2):
      NFS: Report all of a read done in parts to netfs
      NFS: Tie the netfs reference to the pageio header

 fs/nfs/fscache.c  | 23 ++++++++++++-----------
 fs/nfs/fscache.h  | 14 ++++++++++++--
 fs/nfs/pagelist.c |  2 ++
 fs/nfs/read.c     |  4 +---
 4 files changed, 27 insertions(+), 16 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261204-b4-nfs-netfs-reads-1c4b6379509c
