Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149072;
	b=dGXARpxguruHUT5EhSN42X96MHhedYxgIUg9u7xUIXoVcoW5DqQX1ikiHNT0CyNwq663
	 xsH/1Fhag7+6rexkuOAXetuU+sbFgmuetr7h5dhjK/W4hkfoac8fZgWr0yMwHSqTx7tNl
	 a7CbHVltrRvZdjL67vTfIPpGJ9XgZdgm1XXIr1r7cuR7LZnUJjkMKFlx2oSP/Lm8BwwjO
	 DwuQ81TkGeiBml96Bl7wwXwIhtUrEkOfvJEAsRQ0KS9GTrB6uohdAEiUeBJdKIQiyvpDk
	 5WmdH0Qf1T02Mo/LTOi0+g9jEmlmNhcFiZ7IFOb2J9UvdcH88Z7VmElJJ4jlt1uzcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AADGKBXZ3gcSA24Q9WQnbBTrLp5AKRBeQvhVOoUyZac=;
	b=j5ZCNabV1oVzDFVFF9UGcA+EGbZ+P3zLH53764sUq/bBYW09PGgn+aJ7ZsW275X/KeRj
	 OnrOWYNxCPg5ac/LfF5IGMaLAJyRip6cZGUlbH2jnwv0nEZ0aKrVwCRg3XxuzwRjHCkUa
	 NZrDYPf0A0b2mh79fpWx+PoSrbuyI2v0FY8yXHn+r/gxth0I8K+T+0gFwJbLbJRpqGJgB
	 nyFX7/YcAfakL5YRMGfGn1GG+EDnnhcME2TZqd8kC5ah4cA4OLLQHrmdYNpRfh/kLyHJB
	 ANFk3IBOp1pXpvEP4M08VrndZbbZGQ5J4dh/pSkxJ6C7SkQ65SRtK3WBXReULNA5WZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE+LUill;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4836606A338;
	Thu, 24 Dec 2026 21:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE+LUill
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F001F000DB;
	Thu, 24 Dec 2026 21:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149072;
	bh=AADGKBXZ3gcSA24Q9WQnbBTrLp5AKRBeQvhVOoUyZac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mE+LUillYh1YvLWibYUOEuZqxdDnPyIqJV+sH7hjLCQvCf3/3zHpQvXbLuw8YOS+9
	 CO/iDQJ7+sKh+BOaomMd+iW/S43R640j9EDpPGsc1hNJCR/I0f4FzfXNwlgyDGrLSe
	 LMG6Y7C+SSIwrg1JhNPZ8XBwt9aZ+9GguYSooydrCcwAXXPKRTgYphuPr4R/4r8gz9
	 +wJ1sb7m+pjMacJbjPI1ETqnv1Tj6aH1JZMo9Mgs2BtTan8R4xy18M9xPgHvViNekG
	 tn52NzkUKdZ6x1CTB+I1t48Ea9HfOv7UmYS+5ZjBin4zBw6/l72GGmDqYfO7uF45Mb
	 mB9RA3/ys6BNA==
From: Sasha Levin <sashal@kernel.org>
To: Chuck Lever <cel@kernel.org>,
	Greg KH <greg@kroah.com>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in nfsd_unlink()
Date: Thu, 24 Dec 2026 16:51:02 -0500
Message-ID: <2026-12-24-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <5d95ddc2-2a4e-486a-ac36-42d532b426b4@app.fastmail.com>
References: <5d95ddc2-2a4e-486a-ac36-42d532b426b4@app.fastmail.com>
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

On Wed, Dec 23, 2026 at 09:48:46AM -0500, Chuck Lever wrote:
> Hi Greg, where do we stand with this?
>
> Applying those seven patches to v6.18 might work, but the older two
> LTS kernels should get Mike's surgical fix, IMO.

Queued Mike's fix for 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
