Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920518;
	b=NEdmeUGHmzWUHqH9TD22oV0Er2HwlJnuMFpZMF55iECdUiuhfMzzjvXkZehUba8qsiom
	 FLUpdzj06zLGgJDpvpl/i9pF2soRoEHj+ac56tLmMhMz67g9DSFOnEQIaYtHeeD7T9LeF
	 p4z7SnL6QIcUUQ+gZm59XXo38n/c4UmwVr0W0XA5hGJ/v0KVwjfYRPsIVo7qYu0+lkvLa
	 hnA6v12sc3ZxztbgmZYl080ByyVMzVKLiyxMVrDWgz9wBVqYYGUitSCHRQY/Aw6mNY7AM
	 TSb+Aucm2UzoF7TAeLUXrGQjthYCIDEpzMcfFK/InY6tRJHUbmpEpzugyX6EW3lPZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hObrOet8ynYQ1/Zn3v+qFatt5psUqjCYTV6lRz26ZBw=;
	b=A2tFqf1qsAJ0HAiLqfFrdrl7u2LvI9wJ/OMRF20RS9nStwTLVCC6p4joVxWUqk5TLQO5
	 hF+WxWhhLlRCsofW2LC02znuKwH2GIh8/ud5vY3+x86x+yD2g6FD0vaYYtPLpZQNHOaQJ
	 UEQrh1tW/U7zpXt6mVtxR9OcCPDtb2N3+nFI3MkED3CiuLLoHhtBMbww5202k2ZNbbPec
	 OpW6Ite/mAYhv9cQ/4Gyrm+csK470In/7TUihzGquBdOxVVwxtF+huFaAzaq87+7uJJ7M
	 wOZEuHq76Pk5FdBtT3q4Y1Wm3CTn6+kmflC12wqrt1b4bF4KJLDl1Rbbs4DQk++b86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VREREko1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073BA606A31A;
	Thu, 10 Dec 2026 16:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VREREko1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90EF91F00A10;
	Thu, 10 Dec 2026 16:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920517;
	bh=hObrOet8ynYQ1/Zn3v+qFatt5psUqjCYTV6lRz26ZBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VREREko1MdYsIpdFPOZ7/jurKAhnCHE1UbNCsIQ3+bROYze9MCh28vkpyrdIXEogD
	 WZ4CkKjL8pqXTWvRwAXioTiC6PoVlMb7Sdpelp0IwMO81Hbff1LdBsq1jq4mktFP6/
	 /RZ4DPCi3rRgHG6YC3JXJvVOuI/4oQWz65MmSp3OaWvth5cqwnM80e4XnXaqGlCLZC
	 NNjjjT3JGqJjh/PWg4K5DnllfcxmAh/4Z6+EUi33nI+eg0VPwpDZ6fkEYlfA9PlvP/
	 W57tc4OSy0Sq6RUgSBzM07RPSO1pF9EAtXc10MIm9obQ/6R+znYufYFqUhqf7tFOtm
	 qL+32UB83c6sg==
From: Sasha Levin <sashal@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Daejun Park <daejun7.park@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pnfs/blocklayout: include linux/pagemap.h in extent_tree.c
Date: Thu, 10 Dec 2026 11:35:15 -0500
Message-ID: <20261210163515.3829656-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151810.GA8698@lst.de>
References: <20261208012755.2570332-1-sashal@kernel.org> <20261210151810.GA8698@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 04:18:10PM +0100, Christoph Hellwig wrote:
> I don't remember having seen that pagemap.h removal on any list,
> btw.

I couldn't find it on lore either. It's 5d5e31b22113 ("nfs: Remove
pagemap.h from includes") in Willy's pagecache tree. The series only
went out as a pull request to Linus in August, and has been in
linux-next since then:

https://lore.kernel.org/all/apG8g-5krNRUFUuD@casper.infradead.org/

-- 
Thanks,
Sasha
