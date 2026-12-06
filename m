Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.216.48.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564161;
	b=dpfJ3diLi5MY4UAfdoc8UgdFo5TXPltBGwXMxRkdE7pK8ABxWzUhaihZd1yY/GVBI2EH
	 Sc9ygIpNk7BJq1m1Zj4/5Styn0m9UjAlsnRsYFbzWfNi/HWHvvY/r/mkZLuIo5PZdSd27
	 kGe6nQlLVLn8rUru0HwgI3RxGTAyUUhWjRS9RrqXo6HWVkFNXL96D2cpMycu8qt6GB4c8
	 4F+dmeF6rQjotnw9uLQeoTFuVWVCaGM8CEB9Re/0eKHAjtN+rYzNd/MwHBGap3oqwfq4O
	 VI0iN5dBazYR/yGiCKKpDJWdrLuNwsPKy1pl9r/+y1ZXWNsysctBrbu/02LObCfAZtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=RdZ9yNllz8cVNBGZNAmIo/xHavWGW3D3THh8lyXnvzI=;
	b=a9/iPhoIuvAyvAYHLD+jnpuCy9nz3UthDdc6FM059uMz+EFv/I9BsiTw12/1DRMelHZW
	 z4xvoJmQyWb2dAbGYoNsBrrFj7u98oS5h9SwNDNQxp7xTVcLt3o0wmp2sVx2bHBx+PWVp
	 CZRRFW8WyJh0tx8aIVjRoc1WWjxOke81J1Wog0A9AbJI/phQPkkoO5J3QJucv6bdl6Y6S
	 A/wsjqQtJk1yvc76wPTXWNdTEQQRc3UvSTZI0cfGU8m8BaNkdz+KLFukdNVedWBjXjopX
	 4/adIYUud3HcYAoINb0gLvd4tk7xotb9HG68H1yZbeaG4p5G/s4bKuvautq+FuW953Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=noctarius.com;
	spf=pass smtp.mailfrom=noctarius.com;
	dkim=pass header.d=noctarius.com header.i=@noctarius.com header.a=rsa-sha256 header.s=default header.b=UnicNpDr;
	arc=none smtp.remote-ip=95.216.48.227
Received: from mail2.i-styledesign.de (mail2.i-styledesign.de [95.216.48.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36284606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36284606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=noctarius.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=noctarius.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=noctarius.com header.i=@noctarius.com header.a=rsa-sha256 header.s=default header.b=UnicNpDr
Received: from mail2.i-styledesign.de (localhost.localdomain [127.0.0.1])
	by mail2.i-styledesign.de (Proxmox) with ESMTP id 7BF15280B81;
	Sun,  6 Dec 2026 14:35:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noctarius.com;
	s=default; t=1796564151;
	bh=P3u56e8aSB5C14+5RYOkIVo+xPdajxZiEgcJaCdKTK8=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To:From;
	b=UnicNpDr77huV0GdiMzZguI8jXt/pKn26rZZEx3qYedpEMExm1v6kT7RbIFsyBxev
	 wlDIHZQTD2C066SMwJSbdCayQWDVa8mico250B2mQr2ZIKyQBL5+9dwNevByYQ71W1
	 Fv1TmY8dimsSEvjcI+8joxSz6XDdagm+hbCA6GauIirugt9ey8dxqamq+hhioqiSoX
	 /lM1q95zJpatxpDvpYeGxs92B2FWq/GLoYgHjlrXIHJ4JzsFaR0gYm2PbNiTiLXfxL
	 JYeKKrn3Rey45It92ou5PUTQxb2sU+famenyUm7Ilj8EvSayAEbZfkrGnRY9aUskHV
	 19DdCt2bthfWQ==
Received: from inner.mail2.i-styledesign.de (unknown [192.168.63.204])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mail2.i-styledesign.de (Proxmox) with ESMTPS id 16E4028095D;
	Sun,  6 Dec 2026 14:35:50 +0100 (CET)
Received: from smtpclient.apple (ip-037-024-084-210.um08.pools.vodafone-ip.de [37.24.84.210])
	(Authenticated sender: me@noctarius.com)
	by inner.mail2.i-styledesign.de (Postfix) with ESMTPSA id A2A5F5CC333;
	Sun,  6 Dec 2026 14:35:49 +0100 (CET)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] pNFS: reclaim uncommitted layout writes after a
 server restart
From: Christoph Engelbert <me@noctarius.com>
In-Reply-To: <20261204094359.GC23068@lst.de>
Date: Sun, 6 Dec 2026 14:35:38 +0100
Cc: Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org,
 Benjamin Coddington <bcodding@hammerspace.com>,
 Chuck Lever <cel@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <ED714D4A-C5C1-4716-B28C-F164B605E39F@noctarius.com>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
 <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-3-d2b7dff70c94@noctarius.com>
 <20261204094359.GC23068@lst.de>
To: Christoph Hellwig <hch@lst.de>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On 2026-12-04, at 10:43, Christoph Hellwig <hch@lst.de> wrote:
> 
> Wouldn't it make a lot more sense to pass the reclaim flag through
> nfs4_layoutcommit_args instead of adding another method?

Yes, that's true. Patch 1 already adds args->reclaim, and the block layout
is currently the only driver that implements ->prepare_layoutcommit, so
the extra method buys us nothing. I'll prepare a v2 which will call
->prepare_layoutcommit with args->reclaim set and let the block layout
read the flag, which also removes the wrapper pair from patch 4.

Thanks for the review.

