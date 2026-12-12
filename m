Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105731;
	b=nT8neenGrFlfv4L3G3kPDm0TkQHNEG4qdFgp9ypf0xY/hmFj6sSTkf/VcqES+ulwaTdQ
	 I62oXPQzzSCm0joIRLXct+qIzfM7Bx0S/ovdVzD0LeoYAM8VkY54ZY1b2e3CYR7YIb+L0
	 2uSRZTBrwYgrM4K4dsrC9kjHOghnzNSRu8KPzTzcspPmYrlC/KAE4ENAGjv4RVSgWkk2q
	 QNZdvNWlOc9m/7tCRRAM2vnUYm3wDQDkaGhi/hcrU0/GkSDlUBKXSOAUZ5fQ9+/biJTJ7
	 7tWHXSmZVsh7Fdx0abrtpLZ7uErzuetngq9ia7w+PTNhsc83tM0llWNEexNAtdyJr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CbnO+kpG+OphEABq0OlLj0Ld36RX/VvyCCbZbeVtEoQ=;
	b=dHo8SgVVy/3k8vT3R2xCQU2iZD7LCL6E1ntJMro9r+wHTIb2D3LNNaCBsu6+Pj21xz39
	 jrhDXg69svxGy3+slo8iWMN+3R4oo1Jw+A7KTrdfECo9MLFtzwmIdDzugg200QP2c44iY
	 UcBBCEsKf9z17dsYV9he7PtnVWukJXHuSHxGzdPQoGzLZ17FRmblUGxOJvzglvFiucRG/
	 GzIB5J+cJX8a3dyR9ppUubPiOjKZF9V5uC55A/HSZjOXMNQ3cjgxUWSDBh1bKrIIBRGpC
	 MlFu6NmUSELVxN53EJk3SXrofAfCihOMovYgsEfHldlnmcWDX9pYNuCOxnlL8o5o5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkYtf8Ul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9059E606A31A;
	Sat, 12 Dec 2026 20:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkYtf8Ul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEE161F00936;
	Sat, 12 Dec 2026 20:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105731;
	bh=CbnO+kpG+OphEABq0OlLj0Ld36RX/VvyCCbZbeVtEoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkYtf8UlgHO0b0dkxGsKp2YPXPxo3cx0S0aATO66xAzE8of+H0pj1pio4ITNPP9Mh
	 R+KDTQbwVWaj2Vv+m/rzoGgvz4Ym7KAw9MF+PZ9owSi1jK/VeSq/dytCpQk5I4GX1l
	 MoV8El4eFOdNZ7wcwCf6PepnXrDO1cidZ+dQ8QeqJ4wGde0RfIjyyO+y0ikJRLQVqq
	 YpurXXhEEd7bsEhSkwOyXI5mYzTbOvuL1hlcaS48hUP0dnCkgxBEaPdnC8bNjjudMT
	 nzs3TL+N4Phm2mCRZfEQi5BAmzvVvEjELxupDcMemLl8/29EPs1XCr6EHclDTE7yUz
	 UD+abTxgFSQ/Q==
From: Sasha Levin <sashal@kernel.org>
To: Dickson Wu <dickson.wu@certik.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	clm@meta.com,
	chuck.lever@oracle.com,
	anna.schumaker@hammerspace.com,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net,
	linux-wpan@vger.kernel.org,
	devnull+dickson.wu.certik.com@kernel.org
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Sat, 12 Dec 2026 15:01:45 -0500
Message-ID: <2026-12-12-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
References: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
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

> Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
> patch is fine.

Dropped it from 6.1. The bonding patch stays queued.

> 6.6.y has had the same combination since 6.6.160.

6.6 also still handles device removal in the CM event handler, since it doesn't
have 3f4eb9ff9234 ("xprtrdma: Handle device removal outside of the CM event
handler"), so I've queued a revert of the 6.6 copy for the same reason.

-- 
Thanks,
Sasha
