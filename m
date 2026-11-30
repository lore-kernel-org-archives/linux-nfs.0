Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080242;
	b=4OAJF/nuGtvfhDhseQpZkLltadQFKNiKbD64didSW2gkH25l57mQIoGGL6SZrJqMXm5b
	 2Ja33HpTvi75u1SekI7e28W+ImIepF/vMpukWq1A12xvrg7hu7/1PUfKkIYJOJsUqbh6n
	 0xQToVvfZ3+7NELq2HCU8qZjU92fRpeRjNU3cqf5prNqyqEPZW2lXsRdF6xnRn5OFAvyq
	 fq6Q4tbX9/IRX+p6kt0N9vdt0+Xsk6xhayo93pQqUQOb1p2Zmo+2Ty2zW6P4Lvx9lFvrR
	 sKscGR1tA4TqmREeqXkeIQH720muaBPEndE+vbYzSyi7zxQlSv/DWIh9oXbfCpQgIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080242;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o9IOB1aze0vkNRLyk/RQkSze3pxV34JeiY+seLMNcqU=;
	b=nPvo/Ylf6HUEaUt9ROfBQFFuIw80IgRkt9VI68bZyHweHQxBxMwKrMxphKxjuqZQrk13
	 6n/dEvhidR5B80WxgFROSHuOlC1o6XzCWxaxyvN+wcCzqE7bo4hkUeCS8crLWMEekv5H5
	 7VfigCOZVUadxlHgCN61UvJ2YO7oqdGe8yH9D50pb4GLourF8ZFcSu2IBdISjBlezg6+h
	 V2CbUWk6upLqMONxp2F+6KWDpmXmA93x6JHezgLro9Kpwi5fgAOyELUw4E0Oi2EoJf9xY
	 3tf7/iyh5ntSCQhbmgwxfjEwt/I23ODqaht8E2v7iYK6pqhvzck21g9qRQadRX5od9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=PhyCApJD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=f8OhnnI0;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFAD606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFAD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=PhyCApJD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=f8OhnnI0
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id A3FEEEC503F
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:10:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 18:10:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1796080241; x=1796166641; bh=o9IOB1aze0
	vkNRLyk/RQkSze3pxV34JeiY+seLMNcqU=; b=PhyCApJDjUQGeWwtM6ORzpIyJM
	pUVQ0wcfJE6devkLU9kiHHq99jsyhDoWXpthHMQqdYeo2Ky8kpmlMlHMLXzPPcpB
	8av8FcY3vMdXLD8zZncY7T7R+sXUCabVRXzvtHbqa4qtb9ItHoFscMLbQcpmxuBF
	vvq4eGjtdF0NlmYTL8R71onKiEC+IMRL0lb2Ot47qwak1JLo61Q3l2VGesPu2RdI
	5xpfRLvcdnwm2nZX7lyqObbCdOpQ/7Twv0EXNOqIlmUABMklx+rsd05oGSiQuVA8
	N8tX++1GH4FCcSdhKHroSxqXagObvQe5SfAkLoyyJ6mpoR5vLHny1EEW99BQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796080241; x=1796166641; bh=o9IOB1aze0vkNRLyk/RQkSze3pxV
	34JeiY+seLMNcqU=; b=f8OhnnI09HYoP5sb0u23Cc++y5JDLQaIZ3BLAbK27uDQ
	oLhdNnERWTkoahvt+pyL5l8I0MRCTQmqAPSK474aH5VDi3AnnlXg1Yv4T0HjNF8g
	Jciq64hC6+2E/aj1/XVU/Rxe7towp5d+q0SPre6MovkyeqaQYBk9GmPwANaxDEBM
	U219z8q4f/2wIYOz69Eo1AUQAvNo5ofRdJYYtSqOGzr0bvX/8Wg4c0jqBIC0R7Vy
	VCajVbLkcd9s/DwidihnZAZgfrJq9fRFDbLMeFjoRwkLXdjZf+bFagcDysVyYRMM
	Uf7Vh+ENTWyiSG0KCXbB+6VNs6YwL2oF/cn61fzLTA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080241; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:n0g7rCmp4fr9xsqv6huv82taVtqQcePwo0tfeKtNoLqphJG
	ZYqgwwI2HOaQi/DI2FFZsW1q+hI4kUMvgl/77Z1CHI4b2TiEqp5kDQ58bOM8M5+9
	res0E2/114m2HLxoPAauX1z/FbIpAN7tgGEZH/8h1PcWdE+rpruFUox+PcWTf9J+
	h28tgHkHIGdGmaU8vsClOMY49k5LRG0THIWUAlAwURwD3J5ZKAZxhSMc36VFUda8
	jU1XJczZMSvsK6s2lPVqVsqpdurIv7dC5Wxy6A1tzAqdZ2VpjpwZwc66xvek3PJu
	JDbqtrsD9t/9uOIlkr734IsalsIt7JCYA96FNJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:YryBhp4RCPi4AcDBIiCemZstncU7Ys7pjQDycLP1wUY=:o9IOB1aze0vkNRLyk/RQkSze3pxV34JeiY+seLMNcqU=;
X-ME-Sender: <xms:cQIOa5ruGR-GBSCmyj6V0O92BcnRE5nJaZHg3HoUqWqE6ZxO3IbFkg>
    <xme:cQIOayjajSeOl9ENAa5inOsz-GaALeooecdtW0NDUAcQEs-IJRf42c0OZx0M64WWj
    mLt73fBhs1bXUgs4ngXIrtD45GdsRfX7m3aeFj6dcbhLKkeghE>
X-ME-Received: <xmr:cQIOa-hlWLk3pkXxsg6pRllP_dTJqgkTWz-OgI5MmJc8gUuJFGRUR6k-ngtW3XMHLAuzgviy1nNnxpCkPtuAjB7DXemNCL4>
X-ME-Proxy-Cause: dmFkZTEArLxKTOsudV+FTS8NLfOlmoDyVRexEr5TXDzkV8k9j9ehRGRG85+LIXUJ4ltPL3
    Q/qqg9VuFX7UHA7gqv8GvNdfYw5DOm63h1QsX+1OtmApDrJkERrUFHlLPpO+yaQYIr8BzU
    MggItJDvwh5KzkfqgmVdjG5uUweOYot2EWxGK1azPIl+NQMwHsWS7dJbaaJph8xPrxqVom
    Yz8B8P0fywsFHsHHuR6zvGD8OcFaa/a1tSmzDQF5wkcaBEf/j9BKIATJIf4bfnaApWJTzS
    rqaXn2ipIU9WmPc+dXuobNJBpxYc3G0x+knrUMDR9H5oas/h3oB9Akx7ZfJJeDDYHlfdJB
    Z7spZt5sZo8WYk1WqfUjyRGQaJt/Pw8+fFGcAN8gfhaMq0tRN/gYDJPZCSVBQAMNx8U6no
    Z94WUa8NW6IXLKmml9VSjGFsvD62nDCL8rvuA7xnrjrEBllyc2qwqS6NzTNjtV7GHZFY/g
    xciDmOwv+ygrILKg0Riq+ipyx4KbzqEaQ7uqC7C5hUla+l3GxLwFUDwGUp2PP0RnRt1u3b
    Zh49mRAUstHFMQ13/KrK4dq07GDkag0KkDcQQRpqjoLDHJSwlhfA/ir6/TcGzRXuFx7Wo7
    vYBN04OYesj7L03Bahp5k58jkKqCbRrB6i0IyhGgyd7TcgYkqBCDXzX9hNkQ
X-ME-Proxy: <xmx:cQIOawj-sv2OwcWkytxUjMQsrS7lpsHPCV6C906ozxM6xdDOQb21Tw>
    <xmx:cQIOa2IW5yl7JPiZJBVmFdLWIRHDnC37vpWXFT9KQ8a-YJV2s_sX9g>
    <xmx:cQIOa3Ht1BdPeHFQ3AbEWf5I9CBS65R5vdScqBdjDCZkZoLYZqnvCg>
    <xmx:cQIOayTnYatkneaVAV3AlEtwKhdJ-DEb3KpBn1afLjmGc5vXlU6IbQ>
    <xmx:cQIOawvC3PCbyWnKxUda7imODZnln_WOoIsD1oQS9YisxGYC9vNRDDQ6>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:10:39 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: 
Date: Tue,  1 Dec 2026 10:08:32 +1100
Message-ID: <20261130231032.2078979-1-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
Reply-To: NeilBrown <neil@brown.name>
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

In this v6 I've removed the change to d_revalidate in 1/8 as
discussed with Trond, and clarified/improved some barriers
in 2/8.

Thanks,
NeilBrown


 [PATCH v6 1/8] nfs: fix open-blocking with d_fsdata
 [PATCH v6 2/8] nfs: remove d_drop()/d_alloc_parallel() from
 [PATCH v6 3/8] nfs: use d_splice_alias() in nfs_link()
 [PATCH v6 4/8] nfs: don't d_drop() before d_splice_alias()
 [PATCH v6 5/8] nfs: don't d_drop() before d_splice_alias() in
 [PATCH v6 6/8] nfs: Use d_alloc_trylock() in nfs_prime_dcache()
 [PATCH v6 7/8] nfs: use d_alloc_trylock() in silly-rename
 [PATCH v6 8/8] nfs: use d_duplicate()
