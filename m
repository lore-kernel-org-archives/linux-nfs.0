Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413810;
	b=aQX8eQScSb5i9/aPo6pKzNwVKG3109+Q2sGwHZzzCjrnWNeKY5ZfCRxElW7cD3/aov6m
	 IUeZp3a33m5A0vEkdGBYCCcxZOAyLyPg864iHpj5uKxaD4U/CLvkz66QPEilWMzRziEUq
	 wr3cL+tUkreCDpn7Rj4t6pdVd+GmkkJK++lE+RjHd4Y5I305DL0WB5g/yOos4vs9GqNlT
	 VF4icSQU9VijxdwEJ8wAismmCj4tSH4lr3b+K6ZOd5spFv3MzmMUqal+xpMHu+52pn9Rt
	 7bI1hdP2PEJM9p/i/Phl0WwDGDYhEt1XbW6uplACTUAflpEYBCpcMppV2dZAM85gOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CHZeRyUqS2m4fqIfSHSGaH8KcLiavcQJbKNj0zWcZi4=;
	b=A9+GdWq0bxnoZatVupasXkxD66FRiEa5toTwbMrcFKs6vhq2iILo7mMH7gjdr9BOds0U
	 ct8u7mNO4RR5+VBqxTnptIpIE8KNYPs1QvxXDh8oSLnSC4rmgnRRaxW5IQSyCM9POIz1K
	 V3O/FsYIuNsY5JksOZfyMm9dNu5cjkOGTMpbQB3IyOxzdm5W4FdP3IjEKcbLXboWr2oR/
	 WZ9WxlTQ4LobVVGOBH4XpZ8mZj+NQFRnTvRUC/ZuXctAJGA/arXdLj9BWRkOCCa1J8aFG
	 xv9/3jfinNTft6ljotiV3P2IyganN1FffXidC7WtWFyJrUXSMcjkRcEk4wFACnHzavA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek5zWnQ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B8C606A322;
	Fri,  4 Dec 2026 19:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek5zWnQ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A631F0093B;
	Fri,  4 Dec 2026 19:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413810;
	bh=CHZeRyUqS2m4fqIfSHSGaH8KcLiavcQJbKNj0zWcZi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ek5zWnQ67i7LjaxEIRcJyTGsCXaS2n/V8SMMRlmTATKkd0hDZ792Ox+sOif224AfD
	 LsOQ5GyU2CiuOy/gtF3y4sp9K03tt3EOrZEV5ymAwAm6UozR8j/UtkMWwqmKZOEz0f
	 uo9B6i3tigqR0Ioew6/gC4nUUEkjtf+Q4Jbw3/WbUFsztM6ORtkIHKZKVRJoh4r0ps
	 ialu3GsvSypmdkyeYs+xlJGMMSivManCNEbY/qymM+w9N7uXaq6Jl/KpbQnxzBS5Ry
	 aDLNscpmt30DpjMADGfn/6OzWtNMLtGzFlR7DDbmQP+yhb/6LDYC3Q9SuUIaXu8FXP
	 2zjnPfv+qxP2w==
From: Sasha Levin <sashal@kernel.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: Re: [PATCH 6.12.y 0/4] Backport for "NLM/NFSD: Fix lock notifications for async-capable"
Date: Fri,  4 Dec 2026 14:49:49 -0500
Message-ID: <2026-12-04-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

> In Debian we will be in need to apply those ideally with the next round
> of updates we are going to push.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
