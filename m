Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840720;
	b=hdGbMtfAenRe29SsF8yetHzPIXAGU8mTdusQOH1ztqTinkTxk1ydAqICD0RPRjPTwbW6
	 zY4kn+dZJ5vmMmT2h0ZXWmSYyneuBoI9ZMgd3ygxOLKASskkjzNBImaS7olwRi31lzH8+
	 VGLAGzC90QY8gELJzox2bFaWXK4B8O3M2Ck+L3vTmhyLDC55sH8ZoN8JZj5jw1qd1N/+q
	 GZb8++mA0aOG4uxAOwwIZ1922Um8VYQJNXv3ME8769QxZuxLB8NU3i+r7tAmYahwdobpi
	 ErcmAlHajVQVMMAxBGgIsq6JvhKKoA7ljqAPEZOBUE+TSo6pO/qA0hN0W4g1/PgXWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7DN1ubjUDf92euFTASt4Xf12Ixtz0gQKukTk0I89CZE=;
	b=U8b30XPtnk4yQiQ/HK3xUZl0qJaI1416OYoW3Nt9svQMM3TbPrU8h0jJ21l+lNXrpbSl
	 MHwkmk+yj3suSddxsJDvxAy3sd6TUdHEdTNm28hlAe9voYJAEjNvNHbhyAb6ElOgCzffA
	 +NW4wbGyQLdVh9nHlWeQ0OELcwcXd5dsW5BpR5mRpbu49ridCAiK2j+vFQx+9p/maYNNs
	 MfXA3txo6BN/fga3QZffYvAML32MX0FdVeXun3XhQI6sOPTWM85ZpfQ5ldhPeuYDsQ8sz
	 ZFAF4yT/OXRdeonbPKMA9yyb2ZtI1yucneGRSmWHZQm40n8jah334TVAFZxi9ArmwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gm3C0RpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C902606A31A;
	Wed,  9 Dec 2026 18:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gm3C0RpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D421F0092B;
	Wed,  9 Dec 2026 18:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840719;
	bh=7DN1ubjUDf92euFTASt4Xf12Ixtz0gQKukTk0I89CZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gm3C0RpIjcYZEvpG5QIkZ3NiEk89sY78lkJFRk7eBkeBvy1enn+tu7uJtFXERe21Y
	 hnVehJaBdcWVD7FkOhKHgD3zQUz0acKMY5lHWplO7sXlbEa7AZOZzt6kKWw7QqWlK1
	 1HOfP/3P9hzI2lD7d4TH81FsXhAx95UReSskZ7YvTkIQny6YWRYTX/1OzsVnQuJNp2
	 HlPmnotzsKZ5Qudznp9aN3eOcRpcpoLLiVM7rq56Zk81RZmUNJHPShPRcPGoE6fM/f
	 Z+Ll7sqZnNUpiog/UPzPQYdFehsJ0CyxAri+8Fd3sPsqdZZ+9mwoUBXURWytOtjqhg
	 kAm0nkTZDpxqw==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] nfsd: reject size changes on append-only files
Date: Wed,  9 Dec 2026 13:25:15 -0500
Message-ID: <179684070826.639092.16582172595793716926.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209064529.5592-1-dwdnlzj@gmail.com>
References: <20261209064529.5592-1-dwdnlzj@gmail.com>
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

On Wed, 09 Dec 2026 15:45:29 +0900, Jiwoong Wi wrote:
> nfsd_may_truncate() skips NFSD_MAY_TRUNC when the requested size is not
> smaller than the current size. This also skips nfsd_permission()'s
> IS_APPEND check. nfsd_setattr() then passes ATTR_SIZE to notify_change(),
> allowing an NFS client with write access to extend an append-only file.
> At the ext4 size limit, subsequent local appends fail with EFBIG, so
> legitimate writers cannot append new data until the size is repaired.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: reject size changes on append-only files
      commit: 29cb1906e55c58f6ef65e1b7d8288bad812df418

--
Chuck Lever <cel@kernel.org>
