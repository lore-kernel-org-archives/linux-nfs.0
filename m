Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853696;
	b=pKmBRANISBp100qqjGUS6ucH/nsaPdghEsX0XtkBBkO/5i6fF6S5K9GoA07U+Ia0hrVc
	 2Sq/dNiIV6HC7QdOGgzmqCdNKnJt7tFVNnZaz7aXrblZl/4O353EG+YnxkgjXYRjW4lyi
	 6YKlf+Tl0bz+cFO+QinqqSboJ7+6vLj4jXZZUsnDJWP88Qgu8AThLV319kGqn91c55z5Y
	 dHunPoJR7vK0GyREkbOjGJVDsIST11l+Jw6QSgXYBcDGB3/fB2KLFPXVUNBUbFF4AZe6J
	 gmLL2R6CNfAMEK1H/J4Ed9XiZIqXSiAAENYITTe45H5xnEhDv++E77cranlRHq4QbTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853696;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=iLiNZQb/rt3lyINUVF2TK3BCb+9rjnvP7HjXWo9Nf7w=;
	b=BCY4vrQKf2b5BWfTGtw9A7RHeNt2l97aU5AWSzOeYX5Y0Wl+G1kQBARaH1nvS8EyInrj
	 lq5FdAtYLFyeSfXgdHGWs7CtDazSL/rwohf3F3aj1O7rfeQ1LNJkdptmJMR2TSrwr0Q5j
	 G4wJY1XFhBvYZMZVxruGKqq9HGwjXUM1Zi8QyFuDQCcxv7sbkKuGxaDF3EFspJrn7u7F9
	 c5qdI/Fem6+4iwTZUkoEFhqLgd0Qf1q/KBDYiIVLjY7wegklK7vhkynNLPOGVGMXqxehR
	 44hqieia5ejUq5+GgdDbiCzdUrHDHVc8JUpb38z1LGM4NsFTBKMQosgZCyadRUdVxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9fB5dQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662A7606A330;
	Wed,  9 Dec 2026 22:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9fB5dQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786C51F00936;
	Wed,  9 Dec 2026 22:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853695;
	bh=iLiNZQb/rt3lyINUVF2TK3BCb+9rjnvP7HjXWo9Nf7w=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=S9fB5dQ5gehkV+XExoa9KA1BVxfZYoY8QaR6vhdbCcy6PjwZIVniaD9VjvJmH1c8p
	 ySaEKfT/Up73m5zcHe1r5jQ0zF10ltFLTk3OOuLCDz+RiowBYiDnZykmHCNwx5jWM5
	 OK+/XsGS0/OBwYAWl3JsQxJmKDO4Ao4cErzqGchdJjZTv5V1LW/WuKq6h0PWN4I9S0
	 bRJqcH0lMsDkid0gUDHTkxpF5RI7NNYsY/GtNCZAtOAP6P8RChv+uaAYarHaE9bXMQ
	 9A7M89kmGvjArK5CHgXCOiK4tAqj9o0nSu/1NV9S7JL03MlB13TNK1dxRZioglSOJS
	 LpZQyFkWgLd4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 4BFB9380A96C;
	Wed,  9 Dec 2026 22:01:35 +0000 (UTC)
Subject: Re: [GIT PULL] One last NFSD fix for v7.4-rc
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261209215103.707765-1-cel@kernel.org>
References: <20261209215103.707765-1-cel@kernel.org>
X-PR-Tracked-List-Id: <linux-nfs.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261209215103.707765-1-cel@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-3
X-PR-Tracked-Commit-Id: 2d775f3bede520b963e0321c89f8d2a63465d42d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e844957d87c06463e4a63eae5a2544b9fec88b31
Message-Id: <179685369393.2650997.13527850471612544199.pr-tracker-bot@kernel.org>
Date: Wed, 09 Dec 2026 22:01:33 +0000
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

The pull request you sent on Wed,  9 Dec 2026 16:51:03 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e844957d87c06463e4a63eae5a2544b9fec88b31

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
