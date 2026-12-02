Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202426;
	b=F+tMEnQVXPq/bIV+0vd1W5LNRPcOKCaEwLxNOP0wyyEsvgcZ2EMmbmfsPtVGB6PJYN5S
	 02s5N+aeS9jVi+yVDWTRI0C6qMtOohHQiblHYqgv6pciExxHpxPrs9D79gYky6EfRSE7z
	 d/qqjVF/P5cLMo+jzECKmperEmXyfYlofEw8093uuyqAexEPlcloR3wKIvRVNN7FTfmof
	 qjLs1FB9AOF4UN1enNDbShmD3ha0etVh0qCYhdAJJsavAjPboregu8ZdD42jFKkC6l8PP
	 dwNHC2KVEHPQGd1AHkzehcWp+p7VUPTey8SzbxJdwq1unmwtBnOQ5MRkRVR53mTIV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202426;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=q00eFyDTm+xu4uvU0aXPj/BFIH/SgG9yds1IXLurjXE=;
	b=rpp0/o9qcBP+r622Gl608B9c/fhi0p+ZKBNaiwkClDeCr/Y2kfBajVFXcVDBdARsdoGY
	 o56TLbW0IwTBuVW9sFJ8nY+gfzTqbXbEwP1xpUnFbtJHcGYLtl88hkVYWhhP1x5uIQH67
	 +6pdbGUwCDrVpnX8gKjDPQ/o6Z0IdwnYAf8rUn3M9X1sY4JqNw3RqkzGjBqjVvJbegAcr
	 hIPdXTN5dxcGUA+j5exlCnCclsw0eviC/T31W4qHFrxEUGiH8dJLDDdPEgNPPQI3SjWYv
	 ZxteQpjOQsK/1uog/He7oMu23PFknC66cBPQ5NOV5Yo6eBgMQh0b3XHiHECUVf4pHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfdsy75c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E2F606A31A;
	Wed,  2 Dec 2026 09:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfdsy75c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C99A1F0089B;
	Wed,  2 Dec 2026 09:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202425;
	bh=q00eFyDTm+xu4uvU0aXPj/BFIH/SgG9yds1IXLurjXE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nfdsy75c64Zy0tBYPKO7MtoP46B17PXxvoWO9Uo/I6IT9r8Qph3ujFNdRH2OHJ6l/
	 wm7rxcJYGvb0VLHwCMraYeANdoPSKDM6k4SsDI9AMZvxGW61sC1IwbBaLyq+Khhyx0
	 6qSuSr0jzuLUeDerYIZPppVcdIwTFrCqwMvE7T4PwKcM7wLhs24n+cWj9YYjBcy+v0
	 UQSQyCrviSdgB6Xr4A3T1pVhNzxutkWQTAmjAq42sIyksx6ik6vqA6/R3s2IjdbGSO
	 +ehlUU8ua7TBt3M8ZLTT99Nx5VJ6K6MbBIfCfq3ckFP/w4lbrx6VJa3mEKVzYSYNc5
	 8V+4L2HTqSqVQ==
From: Christian Brauner <brauner@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>, linux-fsdevel@vger.kernel.org, 
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129014104.57284-1-ndokutovich@gmail.com>
References: <20261129014104.57284-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Message-Id: <20261202-pinsel-rohling-leber-f98ac8db295a@brauner>
Date: Wed, 02 Dec 2026 10:07:01 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Sun, 29 Nov 2026 04:41:04 +0300, Nikolai Dokutovich wrote:
> The comment on struct export_operations mentions open_by_handle(2), but
> the system call is open_by_handle_at(2).  The same comment block already
> uses the right name for @permission and @open, and so does the commit
> that introduced this line (a39162f77f49).

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] exportfs: name open_by_handle_at(2) in the kernel-doc
      https://git.kernel.org/vfs/vfs/c/cf81e84891af

