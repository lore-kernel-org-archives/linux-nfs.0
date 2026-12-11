Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015427;
	b=tiUP2N2yAU9xcos3eYKJP9l22L7je6e7dzbxvZYGDMraNzirFPlqoDw99qxFPkA4p9Nj
	 ksU3yuq44hYXiG2vyn2KBendKI0czt5Kl88IQyJKWaUy9qxkF7adiHVl3iHH1kSlOdlhj
	 +6TdF7DNJEtvq3+19sesOFK8m0g9hoGU8H1D4Ezd7A/WhQ2PDhl5w0xE8ibH2wSm8aamo
	 14dBkkTg/O9Hw1Hz9HzYN/9fHBoiNW4KQdVQ7HDmS3d4ZeW6gCBo/jsg16RVuaZy7LHm1
	 ifMUbgY77LVp5eTlpWdHmAaCsOvNugrTzu0reakzSRetDApqiSfWhJbiWiZvzaVHflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q0ySjc9iLBRGpXzcqyrnQsGoLjTmbhI6rK/zuFfPTn8=;
	b=hJxo8ceSQQ+yNHEvMQGWpLVHZBFuDaanr4UQ1ZNctQ83HLXIv4o1HeV+ylzJcPirTGwH
	 gSULPIIgXwxfv01imKWwJSpqqpV4jPPCl5ecqyXWoAePk88/iGEDDaTlLMdjb0tJvCcD2
	 UTK7rLrvP8NDMnlwyOd7nNJW8ETlYxTD8sMCXP6pGmAT/rcmVCL4jEE0kpTbbSr/qscNB
	 8eBl7VKoRwTRcKuShntVjDB42FHLhUjWZCa9ObqSnKcaEiqHrGSgyP0nZIb383TEKqoml
	 qN2Sn0Tir+1hI6r69EYadLjOwOwTZBCk2b2Sr+4lilzzxXwPmoPrQm/8r1mAnofFFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lml6Vn1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23197606A31A;
	Fri, 11 Dec 2026 18:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lml6Vn1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056621F01567;
	Fri, 11 Dec 2026 18:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015426;
	bh=Q0ySjc9iLBRGpXzcqyrnQsGoLjTmbhI6rK/zuFfPTn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lml6Vn1WeE24Vz6Rs8Wx/dqhsnCzwNEhP7tvT/NBIZjWPpJLW2Tb50BefuNVpXSmc
	 Lwh+CJItjo+xp5e9BhQyRhaPcI7i9sFUFA2S+Kgz+FZpnf2Mpp8jNHVU8XSedmtoLk
	 3dSSRuGUOaAX+e96vYuDxZHOKd9c9U+VYP8c/Y6xmi4MAze9r92y8s/wb76bteSFuI
	 BkTYhbJxInyEiNJAYLvYvE9y/aXrGlm+eS+bZ8ZEnVtrced4odT6WghQeWbVbaa1MA
	 /QMatyVG0GZdydZBLvJPnK6i8Tk7xXr8NKSTag5e7aTTBp3HyHuZxIDCJOyp93wQeD
	 Vd4/DJkVYfK5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Chris Mason <clm@meta.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net,
	linux-wpan@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Fri, 11 Dec 2026 13:56:35 -0500
Message-ID: <2026-12-11-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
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

> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
> 2. bonding: prevent potential infinite loop in bond_header_parse()
>    (CVE-2026-23451).

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
