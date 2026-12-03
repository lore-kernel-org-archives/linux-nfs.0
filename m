Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316161;
	b=tYA7vQpYc19VzCtIu+8nbp5GbgKKe3UIQ1o8qjzJzMP4JGdGmakBLjfbCYiW98/lJRd2
	 p5kEyqcy/ZO5lYdqSYc/HvzZzckbWFjY/+TeOoCrW5BaXpdtmdHdJrZM05INeH/NdfK/C
	 ckHzTV9iR/q2PZZF6hu6jFx6izTrtFqBIquM/SF/3Tw0KCLEGoDVf2YK2U7kOgZMoULVF
	 Pz/mrf9NGMWXKy1S1MrLBR3ziCofunrSASXFDFdb7XSyO208O8sGKe4A2KfKWsng93e8a
	 GUTIbAFTVhjeWCCXBvPA7yTD9aGiCM32J9pcId6vl5NtigK7uJ4UQ+FUskr2gEcEoww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316161;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=1WVwY2uEZ8FhuyLjrWMtVr3BbCkm9gLi0jQOs5Y7jlQ=;
	b=BQsR8La1uFL3p8yFidDpxn04nFOYrH1azjyFblU6bC7N3Knqpgdr1DUz/3qZXF1iP1hc
	 J98vl+21eL2ps3KG2s0HCyrvZjCoCSjKkBxE0qsQOp4xnbbstsO1pNe7/9tfAIVxGYe9g
	 8BMUOiin4aPp/lirBZONLiXmpgBCsu0CF/GdbWWG7/GsBXL+KnT2pawFoWz0aWQwEn3mN
	 K+kzv4MyJLJ6Z3bgUHuUXfwZRf4xYMCKB7HKiw8FrZWYP2rtPTJqF1ABmp4E22s1ZLjFQ
	 UnZMBFjc5A6OT0YLi6qRD5wDuXfrMoIHpmTQ56jknOEtOOcZhFMM2sjNlehotvsxVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLNeQ1jk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DB9606A680
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLNeQ1jk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19EE1F00898;
	Thu,  3 Dec 2026 16:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316161;
	bh=1WVwY2uEZ8FhuyLjrWMtVr3BbCkm9gLi0jQOs5Y7jlQ=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=CLNeQ1jkWqS+SJAaSTao+q4+/FaZsCDYly+ABIiD+Ie4k2nQ1A+jHmwKOEoOYq1YQ
	 mK1evR3hdq0+4z4ZAPwbD4sdLtCj/tfG1tjlQcmygvIyloxOFIPnP+fLPxzbXflLhh
	 vRyW08mcFyRvDwgHamPjB8JZDtCOP77yZDpQp2fOt8Hgtqj7oTn14M0U1wtkcbZo67
	 lHZjSucVMLFG3/3Nt+z7qeAq9tHwEonK2g7RNRMrpcun9uNCHxa/CCHAhCkUlqGSSl
	 nrycev1MGWUBbE993Yid0ctvxlSOqSRxWt7xQaEa+3M5AL2VlDd04UzEFsAOO80t36
	 8CnPnY8BO7NQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B443805D97;
	Thu,  3 Dec 2026 16:42:41 +0000 (UTC)
From: "kernel.zie66 via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:35 +0000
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
To: linux-nfs@vger.kernel.org, anna@kernel.org, cel@kernel.org, 
 jlayton@kernel.org, trondmy@kernel.org
Message-ID: <20261203-b221261c3-144fca9649ac@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

kernel.zie66 writes via Kernel.org Bugzilla:

Okay, since this is a problem for more than just me, I can take a look and report back. I'm a n00b, so it disect might take a bit, but in either cases, I'll at least give it a try and report back. Thanks.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221261#c3
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

