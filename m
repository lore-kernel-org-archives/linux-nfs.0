Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058491;
	b=nDcuSU7esWzpmWa484vabhWV/o7gsUiCobd2iz4yDpiBXrdTstlQ8p7GSaO4Bm4Zfhtm
	 eZRQDZVC5g7oAnNl6ngYqZhmZHH4pWD0lP+enmiKtx6Q33k8Tq1HAD5jg6mlnXaVw2SLC
	 GgoURJYLOxMV3nEkQCqEV4tpva+ZkFTy3Xb0AZ4uL/1oECMp57YsY8im2rV/16spssenL
	 kk4FU4Vo9VdULu9Lf+xoOA3yGV8pGQ7yDy08NS4g7JHpCJ7CzxjI7lrlcQNQrkznrfDZ6
	 Lqq5CgZY5QgB/6emU9JAz7XGoNsBQvuBd0i5lkyQIQuOKagFQ8Zku50VYaGhXACrfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058491;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+IyQzUkVXFPU3RZl9mXd638Vu1bXSbm22kmDMtbJ3ck=;
	b=CCJCDJdtvcF+bMselrf1HrarEXOlv+0/trfGygL2D6bfPyb1/qUPtwRt6XatLJJccTo7
	 9CXkLj1d029V5N5DzX0z3z2f5Sr1B9s6YXZSzmxGWWD/7Dp/BxpK6yvGG0xncAuW15Q2u
	 dTETtTwX/9ikxomsMjMpOE1LjfSD82sWMuGXgv3uj3RBqaSXBoB8GcYX2i1rutVS5LOff
	 tBgCaV1+TuVpwB7OO/UkxVY6NGcLM2192dpcN+IfIpKOzkTY0xopbeFjVLIhdi4ztId1K
	 DnIgOmv+i0DfQexPghF/DhpzkEWOjGtevZIVBcC/hKqdSVqwepK6gDmZTumeT5bbtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doaQBFQe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D46606A31A;
	Wed, 23 Dec 2026 20:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doaQBFQe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030591F000DB;
	Wed, 23 Dec 2026 20:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058491;
	bh=+IyQzUkVXFPU3RZl9mXd638Vu1bXSbm22kmDMtbJ3ck=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=doaQBFQeJxY0jviKqm1VIruBLu5z9g6uv1ZMrsO+VJTBqAXiBdNJkWz33WB09vTA8
	 mt+TuhZy8gNbvHUJtOzv6iRAEOLqRnlWZo3iBzThPGEAjLLWl+0fanItDpGHtAi6Si
	 XEpKb3BvHauJn86MPjEnfYIFlwRrzN7p8E5CHx/0OXLuBxHzdaCCvwX1fqzXCXnnbq
	 Fd8RuKAlKutbO/o2gEej8oSbewKNNH0JZw3mIbDLYnE/4CpzEpaT+z/YFH2HJZqMBN
	 +T1fCkYC15MdH5lImGvfZcA384udsmvzXenHyPMiTyWaUnYf5aUREf+5jTM4aMpRaq
	 Go+6Gpp24wpGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E233808236;
	Wed, 23 Dec 2026 20:41:30 +0000 (UTC)
Subject: Re: [GIT PULL] NFSD changes for the v7.5 merge window
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223153054.808122-1-cel@kernel.org>
References: <20261223153054.808122-1-cel@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223153054.808122-1-cel@kernel.org>
X-PR-Tracked-Remote: https://kernel.googlesource.com/pub/scm/linux/kernel/git/cel/linux tags/nfsd-7.5
X-PR-Tracked-Commit-Id: fa995b8e0fb8eedc5c95a49fbd024055cdc2f404
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 090fb06e01fdebb19635818006dcc1150b4ec83f
Message-Id: <179805848947.1966832.2776081777304538972.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 20:41:29 +0000
To: Chuck Lever <cel@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 10:30:46 -0500:

> https://kernel.googlesource.com/pub/scm/linux/kernel/git/cel/linux tags/nfsd-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/090fb06e01fdebb19635818006dcc1150b4ec83f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
