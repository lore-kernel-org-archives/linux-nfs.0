Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247928;
	b=WoDNLJdj1hsLOHIsXfjjMJhjuQIt4FYGT3xvtwgfR+a9uIsjOhXSih94ITWrGP3SYQjL
	 UrrO3dwh1TM9aXJrMnUY5c4S2sigijubbbUB+BgOjtx/q+zpIYrUpG8ycOf19SX3uwbRy
	 mYeacyIdrqwY4SWWsRQrdphs9lE4TSZBpeoeWskgTQDfmrjd8mTJ7m1PfOHuFV+6UAYUG
	 m4kSLSkPVehFzi0cgzeBMQcmnbdeYYRDVTDiKgnYGPnywXXDt1rqJtn7skRWyQ8bGjMNX
	 U2F7Ufxh72Qg6IvPJJpf57L0lLfFbtxyvF/T4b5M9RFRjvWsRfO6580anpeeiQrhDSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CyqDy2TEixAm4CnAdZJ8CAjt55DHX0wdPZdQteez16g=;
	b=OkQNzUkJX1Wcb3KvHHlSE5o1So8Le9WpWe/vkYSb9KLkDzrl81fwA61lH5W7XMRuvDWe
	 G67aEJAXhVG3h3T78zEVGp8WHvC0k58gnyNori0x4wO4r7p5163Q/1SOHBYhW0EtN/cK5
	 dc57aGGT4rd2W3b532qXbJxPmNmRxGUu/MtJ9FSIcGJFoiMjvq5pKz3YrrL8d/BWUEbzj
	 Yb4eXiQLtKCme2qDC/F/0YDcy6dZFN55d0m1Rwyv49reMylffH0pTVStgEW0YUANIDL7H
	 JsHuPlvadSTXrv+s/q7YyBrlOL/udXfTz0hOGUm0OWfeuP0ZZDs8uVegT9JOHNRC81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+Y7dy1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6747606A32D
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 21:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+Y7dy1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6B4C1F000C1;
	Wed,  2 Dec 2026 21:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247927;
	bh=CyqDy2TEixAm4CnAdZJ8CAjt55DHX0wdPZdQteez16g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V+Y7dy1lFjFM9s7TdAvDsCJF0yWA99/uQ3A48fQxncN2rY00UX78VyuDp+43VEVOH
	 BeiTvf16XfnUI+F7iJ4tzwdKAHUN7bVesS1+BkkF893txfTNHVNeG8qX1m9QKScDHo
	 MxY5d5zRC5tURofY4UftSvLQehq4V73qnWdqAkuUjMhlUFYiOBSdkBYjitHfpTljaK
	 pFocM0IMc2eJIcuKwUDP3eOcP/xRZrcgkTqCt05+p7ZJ75HbDvNegKDktRmZWOEnTN
	 BebFvzwtgtOIqqtVFD8gxOldmKuRd82pbDOO/zJ/Tgs+X8Iiv6jA5jOTyg0g/wyBPe
	 jTcq7r5T/Tf5Q==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] nfsd: more fixes for delegated timestamp issues
Date: Wed,  2 Dec 2026 16:45:24 -0500
Message-ID: <179624791432.651081.4395508877883897084.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
References: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 02 Dec 2026 14:25:37 -0500, Jeff Layton wrote:
> This fixes some problems with delegated timestamps that cause some pynfs
> tests to fail (in particular DELEG27 and the new, as-yet unmerged
> DELEG30 and DELEG31 tests).
> 
> I'm still looking at a rework of the delegated timestamp handling to
> not use FMODE_NOCMTIME, but for now I thought it best to fix up the
> known bugs as best we can first.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/5] nfsd: skip the owner check when CB_GETATTR applies delegated times
      commit: bfb34f25820ff29b43172bcf85d1230b747672d6
[2/5] nfsd: report vetted delegated times in GETATTR replies
      commit: aec6ef5b22e97b35135ce80138c14bfe1fe38872
[3/5] nfsd: don't reapply unchanged CB_GETATTR times
      commit: a8e0970a596270c7141964cb4d5ec0830904c3cf
[4/5] nfsd: check for unchanged CB_GETATTR times under the shared inode_lock
      commit: 40b2beea3ac9f896fe827e1bf1e1af015faec8aa
[5/5] nfsd: apply delegated times from CB_GETATTR when change and size match
      commit: e184dd67baccccaa897e15e0162f156e12818bd3

--
Chuck Lever

